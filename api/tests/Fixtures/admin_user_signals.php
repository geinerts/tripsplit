<?php
declare(strict_types=1);
// Runs admin_users_with_account_signals() and the sign_in=email filter of
// admin_user_search() against SQLite with schema checks stubbed.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
function table_name(string $key): string { return 'trip_' . $key; }
function json_out(array $payload, int $status = 200): void { throw new RuntimeException('Unexpected response'); }
function social_auth_identity_table_available(PDO $pdo): bool { return true; }
function push_tokens_table_available(PDO $pdo): bool { return true; }
function users_email_verified_at_column_available(PDO $pdo): bool { return true; }
require __DIR__ . '/../../lib/actions/admin_panel_actions.php';

// $withCapability = false drops the has_password column (before the migration).
$database = static function (bool $withCapability): PDO {
    $pdo = new PDO('sqlite::memory:');
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    $pdo->exec('CREATE TABLE trip_users (id INTEGER PRIMARY KEY, nickname TEXT, email TEXT, account_status TEXT,
        created_at TEXT, password_hash TEXT, email_verified_at TEXT, guest_trip_id INTEGER'
        . ($withCapability ? ', has_password INTEGER NULL' : '') . ')');
    $pdo->exec('CREATE TABLE trip_user_identities (user_id INTEGER, provider TEXT)');
    $pdo->exec('CREATE TABLE trip_push_tokens (user_id INTEGER, platform TEXT)');
    $pdo->exec('CREATE TABLE trip_trip_members (trip_id INTEGER, user_id INTEGER)');
    $pdo->exec('CREATE TABLE trip_refresh_tokens (user_id INTEGER, last_used_at TEXT)');
    $pdo->exec('CREATE TABLE trip_premium_grants (user_id INTEGER, revoked_at TEXT, starts_at TEXT, ends_at TEXT)');
    // Social sign-ups store a random placeholder hash with has_password = 0.
    $users = [
        [1, 'Password user', 'a@example.invalid', 'active', '2026-11-01', 'hash', '2026-11-01', 1],
        [2, 'Apple user', 'b@example.invalid', 'active', '2026-11-02', 'placeholder', null, 0],
        [3, 'Both', 'c@example.invalid', 'active', '2026-11-03', 'hash', null, 1],
        [4, 'Empty hash', null, 'deleted', '2026-11-04', '', null, null],
        [5, 'Legacy Google', 'e@example.invalid', 'active', '2026-11-05', 'placeholder', null, null],
        [6, 'Legacy password', 'f@example.invalid', 'active', '2026-11-06', 'hash', null, null],
    ];
    $columns = 'id, nickname, email, account_status, created_at, password_hash, email_verified_at'
        . ($withCapability ? ', has_password' : '');
    $insert = $pdo->prepare("INSERT INTO trip_users ({$columns}) VALUES (?,?,?,?,?,?,?" . ($withCapability ? ',?' : '') . ')');
    foreach ($users as $user) {
        $insert->execute($withCapability ? $user : array_slice($user, 0, 7));
    }
    $pdo->exec("INSERT INTO trip_user_identities VALUES (2,'apple'),(3,'google'),(5,'google')");
    $pdo->exec("INSERT INTO trip_push_tokens VALUES (1,'ios'),(1,'ios'),(1,'android'),(3,'android')");
    return $pdo;
};

$run = static function (PDO $pdo): array {
    $rows = $pdo->query("SELECT id, nickname, " . admin_has_password_login_sql($pdo) . "
        FROM trip_users ORDER BY id")->fetchAll();
    $filtered = array_column(admin_user_search($pdo, ['sign_in' => 'email'], '2026-11-12 08:00:00')['users'], 'id');
    sort($filtered);
    return ['users' => admin_users_with_account_signals($pdo, $rows), 'email_filter' => $filtered];
};

$current = $run($database(true));
$legacy = $run($database(false));
echo json_encode([
    'users' => $current['users'],
    'email_filter' => $current['email_filter'],
    'legacy_users' => $legacy['users'],
    'legacy_email_filter' => $legacy['email_filter'],
    'empty' => admin_users_with_account_signals($database(true), []),
], JSON_THROW_ON_ERROR);
