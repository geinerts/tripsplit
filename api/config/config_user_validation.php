<?php
declare(strict_types=1);

function get_me(): array
{
    $pdo = db();
    $accessToken = bearer_access_token_from_header();
    if ($accessToken === '' || !function_exists('resolve_user_id_from_access_token')) {
        json_out(['ok' => false, 'error' => 'Missing or invalid access token.'], 401);
    }

    $userId = (int) resolve_user_id_from_access_token($accessToken);
    if ($userId <= 0) {
        json_out(['ok' => false, 'error' => 'Missing or invalid access token.'], 401);
    }

    $row = function_exists('fetch_me_row_by_id') ? fetch_me_row_by_id($pdo, $userId) : null;
    if (!$row) {
        json_out(['ok' => false, 'error' => 'User not found.'], 401);
    }
    if (function_exists('assert_user_account_is_active')) {
        assert_user_account_is_active((array) $row);
    }
    if (function_exists('assert_user_email_verified')) {
        assert_user_email_verified((array) $row);
    }

    $firstName = trim((string) ($row['first_name'] ?? ''));
    $lastName = trim((string) ($row['last_name'] ?? ''));
    $fullName = trim($firstName . ' ' . $lastName);
    $displayName = $fullName !== '' ? $fullName : trim((string) ($row['nickname'] ?? ''));

    return [
        'id' => (int) ($row['id'] ?? 0),
        'full_name' => $fullName !== '' ? $fullName : null,
        'nickname' => $displayName,
    ];
}

function validate_nickname(string $nickname): string
{
    $nickname = trim(preg_replace('/\s+/', ' ', $nickname) ?? '');
    if (str_length($nickname) < 2 || str_length($nickname) > 32) {
        json_out(['ok' => false, 'error' => 'Nickname must be 2-32 chars.'], 400);
    }

    if (!preg_match('/^[\p{L}\p{N} ._\-]+$/u', $nickname)) {
        json_out(['ok' => false, 'error' => 'Nickname has unsupported characters.'], 400);
    }
    ensure_text_has_no_links($nickname, 'Nickname');

    return $nickname;
}

function safe_substr_for_name(string $value, int $max): string
{
    if ($max <= 0) {
        return '';
    }
    if (function_exists('mb_substr')) {
        return (string) mb_substr($value, 0, $max);
    }
    return substr($value, 0, $max);
}

function derive_legacy_nickname_from_names(string $firstName, string $lastName): string
{
    $candidate = trim(preg_replace('/\s+/', ' ', $firstName . ' ' . $lastName) ?? '');
    if ($candidate === '') {
        $candidate = 'Traveler';
    }

    // Keep compatibility with existing nickname column validation rules.
    $candidate = preg_replace('/[^\p{L}\p{N} ._\-]+/u', '', $candidate) ?? '';
    $candidate = trim(preg_replace('/\s+/', ' ', $candidate) ?? '');

    if (str_length($candidate) > 32) {
        $candidate = trim(safe_substr_for_name($candidate, 32));
    }
    if (str_length($candidate) >= 2) {
        return $candidate;
    }

    $fallback = trim(preg_replace('/\s+/', ' ', $firstName) ?? '');
    $fallback = preg_replace('/[^\p{L}\p{N} ._\-]+/u', '', $fallback) ?? '';
    $fallback = trim($fallback);
    if (str_length($fallback) > 32) {
        $fallback = trim(safe_substr_for_name($fallback, 32));
    }
    if (str_length($fallback) >= 2) {
        return $fallback;
    }

    return 'Traveler';
}

function ensure_text_has_no_links(string $value, string $fieldLabel): void
{
    $value = trim($value);
    if ($value === '') {
        return;
    }

    if (preg_match('/https?:\/\/|www\./i', $value)) {
        json_out(['ok' => false, 'error' => $fieldLabel . ' must not contain links.'], 400);
    }
}

function validate_date_iso(string $value): string
{
    $value = trim($value);
    if (!preg_match('/^\d{4}-\d{2}-\d{2}$/', $value)) {
        json_out(['ok' => false, 'error' => 'Date must be YYYY-MM-DD.'], 400);
    }

    $dt = DateTime::createFromFormat('Y-m-d', $value);
    if (!$dt || $dt->format('Y-m-d') !== $value) {
        json_out(['ok' => false, 'error' => 'Date is invalid.'], 400);
    }

    return $value;
}

function validate_amount_cents($value): int
{
    if (is_string($value)) {
        $value = str_replace(',', '.', trim($value));
    }

    if (!is_numeric($value)) {
        json_out(['ok' => false, 'error' => 'Amount must be numeric.'], 400);
    }

    $amount = (float) $value;
    if ($amount <= 0 || $amount > 9_999_999_999) {
        json_out(['ok' => false, 'error' => 'Amount out of range.'], 400);
    }

    return (int) round($amount * 100);
}

function cents_to_decimal(int $cents): string
{
    return number_format($cents / 100, 2, '.', '');
}

function str_length(string $value): int
{
    if (function_exists('mb_strlen')) {
        return (int) mb_strlen($value);
    }
    return strlen($value);
}

function cents_to_float(int $cents): float
{
    return (float) cents_to_decimal($cents);
}

function decimal_to_cents($value): int
{
    return (int) round(((float) $value) * 100);
}

function normalize_user_ids(array $ids): array
{
    $out = [];
    foreach ($ids as $id) {
        $intId = (int) $id;
        if ($intId > 0) {
            $out[$intId] = $intId;
        }
    }
    return array_values($out);
}

function require_valid_user_ids(PDO $pdo, array $ids, bool $requireAtLeastOne = true): array
{
    $ids = normalize_user_ids($ids);
    if ($requireAtLeastOne && count($ids) < 1) {
        json_out(['ok' => false, 'error' => 'Pick at least one user.'], 400);
    }
    if (!$ids) {
        return [];
    }

    $placeholders = implode(',', array_fill(0, count($ids), '?'));
    $hasAccountStatus = function_exists('users_account_status_column_available')
        ? users_account_status_column_available($pdo)
        : false;
    $accountSelect = $hasAccountStatus ? ', account_status' : '';
    $stmt = $pdo->prepare(
        'SELECT id' . $accountSelect . '
         FROM ' . table_name('users') . "
         WHERE id IN ($placeholders) AND guest_trip_id IS NULL"
    );
    $stmt->execute($ids);
    $rows = $stmt->fetchAll();
    $existing = array_map('intval', array_column($rows, 'id'));
    sort($existing);
    $copy = $ids;
    sort($copy);

    if ($existing !== $copy) {
        json_out(['ok' => false, 'error' => 'Some selected users do not exist.'], 400);
    }
    if ($hasAccountStatus) {
        foreach ($rows as $row) {
            $status = function_exists('normalize_user_account_status')
                ? normalize_user_account_status($row['account_status'] ?? 'active')
                : strtolower(trim((string) ($row['account_status'] ?? 'active')));
            if ($status !== 'active') {
                json_out(['ok' => false, 'error' => 'Some selected users are unavailable.'], 409);
            }
        }
    }

    return $ids;
}

/**
 * Trip invitations may target only people the actor already knows: accepted friends,
 * or people who already share a trip with the actor. Any other id, and inactive or
 * guest accounts, get the same answer as an id that does not exist, so the endpoint
 * cannot be used to list users (docs/api/trip-invitations.md).
 */
function require_invitable_user_ids(PDO $pdo, int $actorId, array $ids, bool $requireAtLeastOne = true): array
{
    $ids = array_values(array_filter(normalize_user_ids($ids), static fn(int $id): bool => $id !== $actorId));
    if ($requireAtLeastOne && count($ids) < 1) {
        json_out(['ok' => false, 'error' => 'Pick at least one user.'], 400);
    }
    if (!$ids) {
        return [];
    }
    if (count($ids) > 100) {
        json_out(['ok' => false, 'error' => 'Invite at most 100 people at a time.'], 400);
    }

    $placeholders = implode(',', array_fill(0, count($ids), '?'));
    $hasAccountStatus = function_exists('users_account_status_column_available')
        && users_account_status_column_available($pdo);
    $statusSql = $hasAccountStatus ? ' AND u.account_status = "active"' : '';
    $stmt = $pdo->prepare(
        'SELECT u.id
         FROM ' . table_name('users') . ' u
         WHERE u.id IN (' . $placeholders . ') AND u.guest_trip_id IS NULL' . $statusSql . '
           AND (
             EXISTS (SELECT 1 FROM ' . table_name('friends') . ' f
                     WHERE f.status = "accepted"
                       AND ((f.user_a_id = ? AND f.user_b_id = u.id)
                         OR (f.user_b_id = ? AND f.user_a_id = u.id)))
             OR EXISTS (SELECT 1 FROM ' . table_name('trip_members') . ' mine
                        JOIN ' . table_name('trip_members') . ' theirs ON theirs.trip_id = mine.trip_id
                        WHERE mine.user_id = ? AND theirs.user_id = u.id)
           )'
    );
    $stmt->execute(array_merge($ids, [$actorId, $actorId, $actorId]));
    $allowed = array_map('intval', array_column($stmt->fetchAll(), 'id'));
    sort($allowed);
    $copy = $ids;
    sort($copy);
    if ($allowed !== $copy) {
        json_out(['ok' => false, 'error' => 'Some selected users do not exist.'], 400);
    }

    return $ids;
}

function all_registered_user_ids(PDO $pdo): array
{
    $usersTable = table_name('users');
    $rows = $pdo->query('SELECT id FROM ' . $usersTable . ' ORDER BY created_at ASC, id ASC')->fetchAll();
    $ids = array_map(static fn(array $row): int => (int) $row['id'], $rows);
    $ids = normalize_user_ids($ids);
    if (count($ids) < 1) {
        json_out(['ok' => false, 'error' => 'No users in group yet.'], 400);
    }
    return $ids;
}

function secure_shuffle(array $items): array
{
    $count = count($items);
    if ($count <= 1) {
        return $items;
    }

    for ($i = $count - 1; $i > 0; $i--) {
        $j = random_int(0, $i);
        $tmp = $items[$i];
        $items[$i] = $items[$j];
        $items[$j] = $tmp;
    }

    return $items;
}
