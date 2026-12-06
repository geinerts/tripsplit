<?php
declare(strict_types=1);

// ── Config constants ───────────────────────────────────────────────────────────

define('ADMIN_SESSION_COOKIE',   'splyto_admin_sess');
define(
    'ADMIN_SESSION_TTL',
    defined('ADMIN_PANEL_SESSION_TTL_SEC') ? (int) ADMIN_PANEL_SESSION_TTL_SEC : 7200
); // 2 h sliding by default (configurable via TRIP_ADMIN_PANEL_SESSION_TTL_SEC)
define('ADMIN_MAX_SESSIONS',     5);      // concurrent 2FA-verified sessions per admin user
define('ADMIN_MAX_PENDING_SESSIONS', 3);  // password-only sessions still waiting for 2FA
define('ADMIN_PASSWORD_BCRYPT_COST', 12);
// A bcrypt hash of a random, discarded secret, checked when the username is
// unknown or inactive so that path costs the same as a real admin login.
define('ADMIN_DUMMY_PASSWORD_HASH', '$2y$12$VrQoINHXathb9ALOCmxyLeTbtl4W2hEwhjp8s2wdgQ9P11GzOvrfa');
// 2FA attempts per admin account across all sessions: the first two per
// account and network (IPv6 /64), the last per account from all networks.
define('ADMIN_2FA_ACCOUNT_MAX_PER_WINDOW', 10);   // per RATE_LIMIT_ADMIN_PANEL_WINDOW_SEC
define('ADMIN_2FA_ACCOUNT_MAX_PER_DAY',    30);
define('ADMIN_2FA_ACCOUNT_MAX_PER_DAY_ALL', 100); // per account from all networks

// ── Role helpers ───────────────────────────────────────────────────────────────

/** All roles that have any access. */
function admin_roles_all(): array   { return ['superadmin', 'admin', 'support', 'ops', 'readonly']; }

/** Roles that can perform generic write/delete actions on app data. */
function admin_roles_write(): array { return ['superadmin', 'admin']; }

/** Roles with access to support tools (user lookup, account actions, push logs). */
function admin_roles_support(): array { return ['superadmin', 'admin', 'support']; }

/** Roles with access to ops tools (system, push queue, retry). */
function admin_roles_ops(): array   { return ['superadmin', 'admin', 'ops']; }

function admin_can(array $sess, string ...$roles): bool
{
    return in_array($sess['role'], $roles, true);
}

// ── Session cookie ────────────────────────────────────────────────────────────

function admin_session_token_from_cookie(): string
{
    $raw = trim((string) ($_COOKIE[ADMIN_SESSION_COOKIE] ?? ''));
    return preg_match('/^[a-f0-9]{64}$/', $raw) ? $raw : '';
}

function admin_session_token_hash(string $token): string
{
    $token = trim($token);
    if (!preg_match('/^[a-f0-9]{64}$/', $token)) {
        return '';
    }

    return hash('sha256', $token);
}

function admin_set_session_cookie(string $token): void
{
    $isHttps = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
        || (strtolower((string) ($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '')) === 'https');

    setcookie(ADMIN_SESSION_COOKIE, $token, [
        'expires'  => time() + ADMIN_SESSION_TTL,
        'path'     => '/',
        'secure'   => $isHttps,
        'httponly' => true,
        'samesite' => 'Strict',
    ]);
}

function admin_clear_session_cookie(): void
{
    setcookie(ADMIN_SESSION_COOKIE, '', [
        'expires'  => time() - 3600,
        'path'     => '/',
        'secure'   => true,
        'httponly' => true,
        'samesite' => 'Strict',
    ]);
}

// ── Session CRUD ──────────────────────────────────────────────────────────────

function admin_create_session(PDO $pdo, int $adminUserId, bool $is2faVerified): string
{
    $token     = bin2hex(random_bytes(32)); // Sent only to the secure cookie.
    $tokenHash = admin_session_token_hash($token);
    $ip        = client_ip_address();
    $ua        = substr((string) ($_SERVER['HTTP_USER_AGENT'] ?? ''), 0, 512);
    $expiresAt = date('Y-m-d H:i:s', time() + ADMIN_SESSION_TTL);
    $sessTable = table_name('admin_sessions');

    // Remove expired sessions for this user
    $pdo->prepare("DELETE FROM {$sessTable} WHERE admin_user_id = ? AND expires_at < UTC_TIMESTAMP()")
        ->execute([$adminUserId]);

    // Make room in the new session's own group. A password-only login never
    // signs out a session that passed 2FA; the verified cap is applied when a
    // session passes 2FA (admin_trim_sessions after verification).
    admin_trim_sessions($pdo, $adminUserId, $is2faVerified, null, 1);

    $pdo->prepare("
        INSERT INTO {$sessTable} (token, admin_user_id, ip_address, user_agent, is_2fa_verified, expires_at)
        VALUES (?, ?, ?, ?, ?, ?)
    ")->execute([$tokenHash, $adminUserId, $ip, $ua, $is2faVerified ? 1 : 0, $expiresAt]);

    return $token;
}

/**
 * Keeps at most the cap of verified (or of password-only) sessions for an
 * admin, leaving room for $reserve new ones; the least recently active go
 * first. $keepTokenHash is never removed.
 */
function admin_trim_sessions(
    PDO $pdo,
    int $adminUserId,
    bool $verified,
    ?string $keepTokenHash = null,
    int $reserve = 0
): void {
    $sessTable = table_name('admin_sessions');
    $cap = ($verified ? ADMIN_MAX_SESSIONS : ADMIN_MAX_PENDING_SESSIONS) - $reserve;
    $stmt = $pdo->prepare("SELECT token FROM {$sessTable}
        WHERE admin_user_id = ? AND is_2fa_verified = ?
        ORDER BY last_active_at DESC, created_at DESC");
    $stmt->execute([$adminUserId, $verified ? 1 : 0]);
    $tokens = array_values(array_filter(
        $stmt->fetchAll(PDO::FETCH_COLUMN),
        static fn ($token): bool => $token !== $keepTokenHash
    ));
    $keep = max(0, $cap - ($keepTokenHash !== null ? 1 : 0));
    $delete = $pdo->prepare("DELETE FROM {$sessTable} WHERE token = ?");
    foreach (array_slice($tokens, $keep) as $token) {
        $delete->execute([$token]);
    }
}

/**
 * A key for the typed username that is equal exactly when the database treats
 * two names as the same username: the collation weight of the username
 * column. Outside MySQL (tests) it falls back to the lower-cased name.
 */
function admin_username_limit_key(PDO $pdo, string $username): string
{
    static $collation = null;
    try {
        if ($collation === null) {
            $stmt = $pdo->prepare('SELECT COLLATION_NAME FROM information_schema.COLUMNS
                WHERE table_schema = DATABASE() AND table_name = ? AND column_name = ?');
            $stmt->execute([trim(table_name('admin_users'), '`'), 'username']);
            $name = (string) ($stmt->fetchColumn() ?: '');
            $collation = preg_match('/^[a-z0-9_]+$/', $name) === 1 ? $name : '';
        }
        if ($collation !== '') {
            $weight = $pdo->prepare('SELECT HEX(WEIGHT_STRING(CONVERT(? USING utf8mb4) COLLATE ' . $collation . '))');
            $weight->execute([$username]);
            $key = (string) ($weight->fetchColumn() ?: '');
            if ($key !== '') {
                return 'w:' . $key;
            }
        }
    } catch (Throwable) {
        $collation = '';
    }
    return mb_strtolower($username, 'UTF-8');
}

function admin_resolve_session(PDO $pdo, string $token): ?array
{
    $tokenHash = admin_session_token_hash($token);
    if ($tokenHash === '') {
        return null;
    }

    $sessTable = table_name('admin_sessions');
    $userTable = table_name('admin_users');

    $stmt = $pdo->prepare("
        SELECT s.token, s.admin_user_id, s.ip_address, s.is_2fa_verified,
               u.username, u.email, u.role, u.is_active, u.totp_enabled
        FROM {$sessTable} s
        JOIN {$userTable} u ON u.id = s.admin_user_id
        WHERE s.token = ?
          AND s.expires_at > UTC_TIMESTAMP()
          AND u.is_active = 1
    ");
    $stmt->execute([$tokenHash]);
    $row = $stmt->fetch();
    if (!is_array($row)) {
        return null;
    }

    // Slide the expiry window
    $newExpiry = date('Y-m-d H:i:s', time() + ADMIN_SESSION_TTL);
    $pdo->prepare("UPDATE {$sessTable} SET last_active_at = UTC_TIMESTAMP(), expires_at = ? WHERE token = ?")
        ->execute([$newExpiry, $tokenHash]);

    return $row;
}

// ── Auth guards ───────────────────────────────────────────────────────────────

/**
 * Resolve the current admin session from the cookie.
 * Returns the session+user row. Exits with 401 if invalid.
 * Does NOT enforce 2FA — use require_admin_session() for fully-verified sessions.
 */
function resolve_admin_session_any(): array
{
    $token = admin_session_token_from_cookie();
    $sess  = admin_resolve_session(db(), $token);
    if ($sess === null) {
        json_out(['ok' => false, 'error' => 'Not authenticated.', 'code' => 'unauthenticated'], 401);
    }
    return $sess;
}

/**
 * Require a fully-authenticated admin session: password and 2FA. 2FA is mandatory;
 * an account without it can only reach the enrolment actions.
 * Returns the session row. Exits with 401/403 on failure.
 */
function require_admin_session(): array
{
    $sess = resolve_admin_session_any();
    $denied = admin_session_denial($sess);
    if ($denied !== null) {
        json_out(['ok' => false, 'error' => $denied['error'], 'code' => $denied['code']], $denied['status']);
    }
    return $sess;
}

/** Null when the session passed password and 2FA; otherwise why it is refused. */
function admin_session_denial(array $sess): ?array
{
    if ((int) ($sess['totp_enabled'] ?? 0) !== 1) {
        return ['status' => 403, 'code' => '2fa_enrollment_required',
            'error' => 'Set up two-factor authentication to continue.'];
    }
    if ((int) ($sess['is_2fa_verified'] ?? 0) !== 1) {
        return ['status' => 401, 'code' => '2fa_required', 'error' => 'Two-factor authentication required.'];
    }
    return null;
}

/**
 * Require a fully-authenticated session AND one of the given roles.
 * Returns the session row.
 */
function require_admin_role(string ...$roles): array
{
    $sess = require_admin_session();
    if (!in_array($sess['role'], $roles, true)) {
        json_out(['ok' => false, 'error' => 'Insufficient permissions.', 'code' => 'forbidden'], 403);
    }
    return $sess;
}

// ── Audit logging ─────────────────────────────────────────────────────────────

function admin_audit(
    PDO    $pdo,
    array  $sess,
    string $action,
    ?string $targetType = null,
    ?int    $targetId   = null,
    ?array  $details    = null,
    bool    $strict     = false
): void {
    admin_audit_event(
        $pdo,
        isset($sess['admin_user_id']) ? (int) $sess['admin_user_id'] : null,
        (string) ($sess['username'] ?? ''),
        $action,
        $targetType,
        $targetId,
        $details,
        $strict
    );
}

function admin_audit_event(
    PDO    $pdo,
    ?int   $adminUserId,
    string $adminUsername,
    string $action,
    ?string $targetType = null,
    ?int    $targetId   = null,
    ?array  $details    = null,
    bool    $strict     = false
): void {
    try {
        $tbl     = table_name('admin_audit_log');
        $details = $details !== null
            ? json_encode($details, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES)
            : null;
        $username = trim($adminUsername);
        if ($username === '') {
            $username = 'unknown';
        }
        $pdo->prepare("
            INSERT INTO {$tbl}
                (admin_user_id, admin_username, action, target_type, target_id, details, ip_address)
            VALUES (?, ?, ?, ?, ?, ?, ?)
        ")->execute([
            $adminUserId,
            $username,
            $action,
            $targetType,
            $targetId,
            $details,
            client_ip_address(),
        ]);
    } catch (Throwable $error) {
        if ($strict) {
            throw $error;
        }
        // Non-fatal — don't break the actual action if audit log fails
    }
}

// ── TOTP (RFC 6238) ───────────────────────────────────────────────────────────

function _admin_b32_alpha(): string
{
    return 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
}

function admin_base32_encode(string $bytes): string
{
    $alpha = _admin_b32_alpha();
    $bits  = '';
    $len   = strlen($bytes);
    for ($i = 0; $i < $len; $i++) {
        $bits .= str_pad(decbin(ord($bytes[$i])), 8, '0', STR_PAD_LEFT);
    }
    $out  = '';
    $blen = strlen($bits);
    for ($i = 0; $i + 5 <= $blen; $i += 5) {
        $out .= $alpha[(int) bindec(substr($bits, $i, 5))];
    }
    return $out;
}

function admin_base32_decode(string $encoded): string
{
    $alpha   = _admin_b32_alpha();
    $encoded = strtoupper(preg_replace('/[^A-Z2-7]/', '', $encoded));
    $bits    = '';
    $len     = strlen($encoded);
    for ($i = 0; $i < $len; $i++) {
        $pos = strpos($alpha, $encoded[$i]);
        if ($pos === false) {
            continue;
        }
        $bits .= str_pad(decbin($pos), 5, '0', STR_PAD_LEFT);
    }
    $out  = '';
    $blen = strlen($bits);
    for ($i = 0; $i + 8 <= $blen; $i += 8) {
        $out .= chr((int) bindec(substr($bits, $i, 8)));
    }
    return $out;
}

function admin_totp_generate_secret(): string
{
    return admin_base32_encode(random_bytes(20));
}

function admin_totp_encryption_key_bytes(): string
{
    $configured = trim((string) ADMIN_TOTP_ENCRYPTION_KEY);
    if (strlen($configured) < 32) {
        throw new RuntimeException('TRIP_ADMIN_TOTP_ENCRYPTION_KEY must contain at least 32 characters.');
    }

    return hash('sha256', $configured, true);
}

/** Current key first; the previous key is read-only and only set during rotation. */
function admin_totp_decryption_keys(): array
{
    $keys = [admin_totp_encryption_key_bytes()];
    $previous = defined('ADMIN_TOTP_ENCRYPTION_KEY_PREVIOUS') ? trim((string) ADMIN_TOTP_ENCRYPTION_KEY_PREVIOUS) : '';
    if (strlen($previous) >= 32) {
        $previousBytes = hash('sha256', $previous, true);
        if (!hash_equals($keys[0], $previousBytes)) {
            $keys[] = $previousBytes;
        }
    }
    return $keys;
}

function admin_totp_encrypt_secret(string $secret, ?string $keyBytes = null): string
{
    $secret = strtoupper(trim($secret));
    if (!preg_match('/^[A-Z2-7]{16,128}$/', $secret)) {
        throw new RuntimeException('Invalid TOTP secret.');
    }
    if (!function_exists('openssl_encrypt')) {
        throw new RuntimeException('OpenSSL encryption support is required.');
    }

    $nonce = random_bytes(12);
    $tag = '';
    $ciphertext = openssl_encrypt(
        $secret,
        'aes-256-gcm',
        $keyBytes ?? admin_totp_encryption_key_bytes(),
        OPENSSL_RAW_DATA,
        $nonce,
        $tag,
        '',
        16
    );
    if (!is_string($ciphertext) || strlen($tag) !== 16) {
        throw new RuntimeException('Failed to encrypt TOTP secret.');
    }

    return 'enc:v1:' . base64_encode($nonce . $tag . $ciphertext);
}

function admin_totp_decrypt_secret(string $stored, ?array $keys = null): string
{
    $stored = trim($stored);
    if ($stored === '') {
        return '';
    }

    // Temporary compatibility for rows created before encryption was enabled.
    if (!str_starts_with($stored, 'enc:v1:')) {
        $legacy = strtoupper($stored);
        return preg_match('/^[A-Z2-7]{16,128}$/', $legacy) ? $legacy : '';
    }
    if (!function_exists('openssl_decrypt')) {
        throw new RuntimeException('OpenSSL decryption support is required.');
    }

    $payload = base64_decode(substr($stored, 7), true);
    if (!is_string($payload) || strlen($payload) <= 28) {
        return '';
    }
    $nonce = substr($payload, 0, 12);
    $tag = substr($payload, 12, 16);
    $ciphertext = substr($payload, 28);
    foreach ($keys ?? admin_totp_decryption_keys() as $key) {
        $secret = openssl_decrypt($ciphertext, 'aes-256-gcm', $key, OPENSSL_RAW_DATA, $nonce, $tag);
        if (is_string($secret)) {
            $secret = strtoupper(trim($secret));
            return preg_match('/^[A-Z2-7]{16,128}$/', $secret) ? $secret : '';
        }
    }
    return '';
}

function admin_totp_code(string $secret, int $counter): string
{
    $key    = admin_base32_decode($secret);
    $msg    = pack('J', $counter);                   // 8-byte big-endian unsigned
    $hash   = hash_hmac('sha1', $msg, $key, true);   // 20-byte raw HMAC-SHA1
    $offset = ord($hash[19]) & 0x0F;
    $otp    = (
        ((ord($hash[$offset])     & 0x7F) << 24) |
        ((ord($hash[$offset + 1]) & 0xFF) << 16) |
        ((ord($hash[$offset + 2]) & 0xFF) << 8)  |
         (ord($hash[$offset + 3]) & 0xFF)
    ) % 1_000_000;
    return str_pad((string) $otp, 6, '0', STR_PAD_LEFT);
}

function admin_totp_verify(string $secret, string $code, int $window = 1): bool
{
    return admin_totp_matched_counter($secret, $code, time(), $window) !== null;
}

function admin_totp_uri(string $secret, string $username, string $issuer = 'Splyto Admin'): string
{
    return sprintf(
        'otpauth://totp/%s:%s?secret=%s&issuer=%s&algorithm=SHA1&digits=6&period=30',
        rawurlencode($issuer),
        rawurlencode($username),
        rawurlencode($secret),
        rawurlencode($issuer)
    );
}

require_once __DIR__ . '/helper_admin_totp.php';
require_once __DIR__ . '/helper_admin_password.php';
