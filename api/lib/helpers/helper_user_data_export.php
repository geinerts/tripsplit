<?php
declare(strict_types=1);

// A copy of one user's personal data, for a request under GDPR articles 15 and 20
// (access and portability). Support downloads it from the admin panel's user page
// and sends it to the user; see docs/api/admin-panel-users.md.
//
// Included: what the user gave us or did, and what we record about them. Left out:
// password and token hashes, push tokens, device and provider identifiers, encrypted
// provider tokens and anything about other people beyond the names shown next to the
// user's own records (trip and friend names, who paid). Photo files are listed by
// path, not included. Each section is read on its own: a section that cannot be read
// is named in export.unavailable_sections instead of failing the whole export.

const USER_DATA_EXPORT_FORMAT = 'splyto-user-data-export';
const USER_DATA_EXPORT_VERSION = 2;
// Long histories (notifications, activity) are cut to the newest rows.
const USER_DATA_EXPORT_ROW_LIMIT = 5000;
// Field names that hold a yes or no: is_personal, has_photo, push_..._enabled, paid_by_me and the like.
const USER_DATA_EXPORT_BOOLEAN_FIELDS = '/^(is_|has_)|_enabled$|_by_me$|^(email_verified|show_receipt|share_payment_details_with_trips)$/';

/**
 * The export for one user, or null when the user does not exist. $now is a Unix time.
 *
 * @return array<string, mixed>|null
 */
function user_data_export(PDO $pdo, int $userId, int $now): ?array
{
    $account = user_data_export_rows($pdo, 'SELECT * FROM ' . table_name('users') . ' WHERE id = ?', [$userId]);
    if ($account === []) {
        return null;
    }
    $user = $account[0];

    $sections = [];
    $unavailable = [];
    $truncated = [];
    $section = static function (string $name, callable $read) use (&$sections, &$unavailable): void {
        try {
            $sections[$name] = $read();
        } catch (Throwable) {
            $sections[$name] = null;
            $unavailable[] = $name;
        }
    };
    $limited = static function (string $name, array $rows) use (&$truncated): array {
        if (count($rows) > USER_DATA_EXPORT_ROW_LIMIT) {
            $truncated[] = $name;
            return array_slice($rows, 0, USER_DATA_EXPORT_ROW_LIMIT);
        }
        return $rows;
    };
    $q = static fn(string $sql, array $params = []): array => user_data_export_rows($pdo, $sql, $params);
    $id = [$userId];

    $section('account', static fn(): array => user_data_export_pick($user, [
        'id', 'first_name', 'last_name', 'nickname', 'email', 'email_verified_at', 'has_password',
        'account_status', 'deactivated_at', 'deleted_at', 'created_at', 'avatar_path',
        'preferred_currency_code', 'locale', 'share_payment_details_with_trips',
    ]));
    $section('payment_details', static fn(): array => user_data_export_pick($user, [
        'bank_country_code', 'bank_account_holder', 'bank_account_number', 'bank_iban', 'bank_bic',
        'bank_sort_code', 'bank_routing_number', 'revolut_handle', 'revolut_me_link', 'paypal_me_link',
        'wise_pay_link',
    ]));
    $section('sign_in_methods', static fn(): array => $q('SELECT provider, email, email_verified, last_login_at, created_at FROM '
        . table_name('user_identities') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('sign_in_tokens', static fn(): array => $q('SELECT created_at, last_used_at, expires_at, revoked_at, user_agent, ip_address FROM '
        . table_name('refresh_tokens') . ' WHERE user_id = ? ORDER BY id DESC', $id));
    $section('devices', static fn(): array => $q('SELECT provider, platform, app_bundle, locale, is_active, last_seen_at, created_at FROM '
        . table_name('push_tokens') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('notification_settings', static function () use ($q, $id): ?array {
        $rows = $q('SELECT * FROM ' . table_name('notification_preferences') . ' WHERE user_id = ?', $id);
        if ($rows === []) {
            return null;
        }
        unset($rows[0]['user_id']);
        return $rows[0];
    });
    $section('friends', static fn(): array => $q('SELECT CASE WHEN f.user_a_id = ? THEN f.user_b_id ELSE f.user_a_id END AS friend_user_id,
            o.nickname AS friend_nickname, f.status, CASE WHEN f.requested_by = ? THEN 1 ELSE 0 END AS requested_by_me,
            f.created_at, f.responded_at
        FROM ' . table_name('friends') . ' f
        JOIN ' . table_name('users') . ' o ON o.id = CASE WHEN f.user_a_id = ? THEN f.user_b_id ELSE f.user_a_id END
        WHERE f.user_a_id = ? OR f.user_b_id = ? ORDER BY f.id', [$userId, $userId, $userId, $userId, $userId]));

    $section('trips', static fn(): array => $q('SELECT t.id, t.name, t.trip_mode, t.currency_code, t.status, t.date_from, t.date_to,
            t.destinations_json, t.budget_cents, t.image_path, t.created_at, t.ended_at, t.archived_at,
            CASE WHEN t.created_by = ? THEN 1 ELSE 0 END AS created_by_me, m.role, m.joined_at
        FROM ' . table_name('trip_members') . ' m JOIN ' . table_name('trips') . ' t ON t.id = m.trip_id
        WHERE m.user_id = ? ORDER BY t.id', [$userId, $userId]));
    $section('expenses', static fn(): array => $q('SELECT e.id, e.trip_id, e.expense_date, e.amount, e.currency_code, e.source_amount,
            e.fx_rate_to_trip, e.category, e.subcategory, e.note, e.split_mode, e.is_personal, e.receipt_path,
            CASE WHEN e.paid_by = ? THEN 1 ELSE 0 END AS paid_by_me, payer.nickname AS paid_by_nickname,
            p.owed_cents AS my_share_cents, e.created_at, e.updated_at
        FROM ' . table_name('expenses') . ' e
        LEFT JOIN ' . table_name('expense_participants') . ' p ON p.expense_id = e.id AND p.user_id = ?
        LEFT JOIN ' . table_name('users') . ' payer ON payer.id = e.paid_by
        WHERE e.paid_by = ? OR p.user_id IS NOT NULL ORDER BY e.id', [$userId, $userId, $userId]));
    $section('expense_comments', static fn(): array => $q('SELECT id, trip_id, expense_id, parent_comment_id, body, created_at FROM '
        . table_name('expense_comments') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('reactions', static fn(): array => array_merge(
        $q('SELECT trip_id, expense_id, NULL AS comment_id, emoji, created_at FROM '
            . table_name('expense_reactions') . ' WHERE user_id = ? ORDER BY id', $id),
        $q('SELECT trip_id, expense_id, comment_id, emoji, created_at FROM '
            . table_name('expense_comment_reactions') . ' WHERE user_id = ? ORDER BY id', $id)
    ));
    $section('settlements', static fn(): array => user_data_export_transfers($pdo, table_name('settlements'),
        'id, trip_id, amount_cents, status, marked_sent_at, confirmed_at, created_at, updated_at', $userId));
    $section('payment_requests', static fn(): array => user_data_export_transfers($pdo, table_name('payments'),
        'id, trip_id, amount_cents, status, note, requested_at, marked_sent_at, confirmed_at, cancelled_at, cancel_reason, created_at',
        $userId));
    $section('trip_invitations', static fn(): array => $q('SELECT i.trip_id, t.name AS trip_name,
            CASE WHEN i.created_by = ? THEN \'sent\' ELSE \'received\' END AS direction, i.response, i.created_at, i.expires_at, i.revoked_at
        FROM ' . table_name('trip_invites') . ' i LEFT JOIN ' . table_name('trips') . ' t ON t.id = i.trip_id
        WHERE i.target_user_id = ? OR (i.created_by = ? AND i.target_user_id IS NOT NULL) ORDER BY i.id',
        [$userId, $userId, $userId]));

    $section('quick_splits', static function () use ($q, $id): array {
        $splits = $q('SELECT id, amount_cents, currency_code, category, subcategory, note, split_mode, split_date, receipt_path,
                moved_trip_id, created_at, updated_at FROM ' . table_name('quick_splits') . ' WHERE created_by = ? ORDER BY id', $id);
        foreach ($splits as &$split) {
            $split['people'] = $q('SELECT name, is_payer, owed_cents FROM ' . table_name('quick_split_people')
                . ' WHERE quick_split_id = ? ORDER BY position', [$split['id']]);
            $split['items'] = $q('SELECT name, amount_cents, is_extra FROM ' . table_name('quick_split_items')
                . ' WHERE quick_split_id = ? ORDER BY position', [$split['id']]);
            $split['share_links'] = $q('SELECT show_receipt, created_at, expires_at, revoked_at FROM '
                . table_name('quick_split_shares') . ' WHERE quick_split_id = ? ORDER BY id', [$split['id']]);
        }
        return $splits;
    });
    $section('travel_map', static fn(): array => $q('SELECT id, title, city, region, country, country_code, latitude, longitude, visited_on,
            trip_id, trip_name, CASE WHEN photo_data IS NULL THEN 0 ELSE 1 END AS has_photo, photo_source, created_at FROM '
        . table_name('travel_places') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('live_location', static fn(): array => $q('SELECT trip_id, latitude, longitude, accuracy_m, observed_at, expires_at FROM '
        . table_name('live_locations') . ' WHERE user_id = ?', $id));
    $section('receipt_readings', static fn(): array => $q('SELECT created_at, finished_at, status, error_code, model, cost_microusd FROM '
        . table_name('ai_scans') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('premium', static fn(): array => $q('SELECT source, starts_at, ends_at, revoked_at, created_at FROM '
        . table_name('premium_grants') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('features', static fn(): array => $q('SELECT flag_key, granted_at FROM ' . table_name('user_features')
        . ' WHERE user_id = ? ORDER BY flag_key', $id));
    $section('feedback', static fn(): array => $q('SELECT trip_id, type, status, note, app_platform, app_version, locale, screenshot_path, created_at FROM `'
        . DB_TABLE_PREFIX . 'feedback` WHERE user_id = ? ORDER BY id', $id));
    $section('email_changes', static fn(): array => $q('SELECT old_email, new_email, created_at, verified_at, cancelled_at, consumed_at FROM `'
        . DB_TABLE_PREFIX . 'email_change_requests` WHERE user_id = ? ORDER BY id', $id));

    $section('notifications', static fn(): array => $limited('notifications', $q('SELECT trip_id, type, title, body, is_read, read_at, created_at FROM '
        . table_name('notifications') . ' WHERE user_id = ? ORDER BY id DESC LIMIT ' . (USER_DATA_EXPORT_ROW_LIMIT + 1), $id)));
    $section('emails_sent', static fn(): array => array_map(static function (array $row): array {
        $payload = json_decode((string) ($row['payload_json'] ?? ''), true);
        return [
            'kind' => is_array($payload) && is_string($payload['kind'] ?? null) ? $payload['kind'] : null,
            'accepted_by_provider' => $row['event_type'] === 'email.sent',
            'at' => $row['created_at'],
        ];
    }, $q('SELECT event_type, payload_json, created_at FROM ' . table_name('app_events')
        . " WHERE user_id = ? AND event_type IN ('email.sent', 'email.failed') ORDER BY id", $id)));
    $section('trip_reports', static fn(): array => $q('SELECT trip_id, status, created_at, finished_at FROM '
        . table_name('report_deliveries') . ' WHERE user_id = ? ORDER BY id', $id));
    $section('activity', static fn(): array => $limited('activity', $q('SELECT event_type, entity_type, entity_id, trip_id, created_at FROM '
        . table_name('app_events') . " WHERE user_id = ? AND event_type NOT IN ('email.sent', 'email.failed')
        ORDER BY id DESC LIMIT " . (USER_DATA_EXPORT_ROW_LIMIT + 1), $id)));

    $sections['files'] = user_data_export_files($sections);
    $sections = user_data_export_readable($sections);

    return [
        'export' => [
            'format' => USER_DATA_EXPORT_FORMAT,
            'version' => USER_DATA_EXPORT_VERSION,
            'generated_at' => gmdate('Y-m-d\TH:i:s\Z', $now),
            'user_id' => $userId,
            'unavailable_sections' => $unavailable,
            'truncated_sections' => $truncated,
            'notes' => [
                'Times are UTC. Amounts ending in _cents are in hundredths of the currency.',
                'Photo files are listed under files and sent separately on request.',
                'Each row under sign_in_tokens is one sign-in token. The app swaps its token for a new one regularly, '
                    . 'so one signed-in device leaves many rows; a row without revoked_at is still signed in.',
                'Trips, expenses and settlements are shared records: other members see them too.',
            ],
        ],
    ] + $sections;
}

/**
 * Shapes database values for a reader: trip destinations as a list instead of JSON text,
 * and yes/no fields as true or false instead of 1 or 0. A null stays null (not known).
 */
function user_data_export_readable(array $sections): array
{
    foreach ($sections['trips'] ?? [] as $i => $trip) {
        if (!is_array($trip) || !array_key_exists('destinations_json', $trip)) {
            continue;
        }
        $renamed = [];
        foreach ($trip as $key => $value) {
            if ($key === 'destinations_json') {
                $decoded = is_string($value) ? json_decode($value, true) : null;
                $renamed['destinations'] = is_array($decoded) ? $decoded : null;
            } else {
                $renamed[$key] = $value;
            }
        }
        $sections['trips'][$i] = $renamed;
    }
    return user_data_export_booleans($sections);
}

/** Turns 0/1 into false/true in every field whose name marks it as yes or no. */
function user_data_export_booleans(mixed $value, ?string $key = null): mixed
{
    if (is_array($value)) {
        foreach ($value as $k => $v) {
            $value[$k] = user_data_export_booleans($v, is_string($k) ? $k : null);
        }
        return $value;
    }
    if ($key === null || !preg_match(USER_DATA_EXPORT_BOOLEAN_FIELDS, $key)) {
        return $value;
    }
    if ($value === 0 || $value === '0' || $value === false) {
        return false;
    }
    if ($value === 1 || $value === '1' || $value === true) {
        return true;
    }
    return $value;
}

/** @return list<array<string, mixed>> */
function user_data_export_rows(PDO $pdo, string $sql, array $params = []): array
{
    $stmt = $pdo->prepare($sql);
    $stmt->execute(array_values($params));
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

/** The named fields of a row that exist in it. */
function user_data_export_pick(array $row, array $keys): array
{
    $picked = [];
    foreach ($keys as $key) {
        if (array_key_exists($key, $row)) {
            $picked[$key] = $row[$key];
        }
    }
    return $picked;
}

/** Settlements or payment requests the user is part of, with the other person's name. */
function user_data_export_transfers(PDO $pdo, string $table, string $columns, int $userId): array
{
    $columns = implode(', ', array_map(static fn(string $c): string => 'x.' . trim($c), explode(',', $columns)));
    return user_data_export_rows($pdo, 'SELECT ' . $columns . ',
            CASE WHEN x.from_user_id = ? THEN \'paying\' ELSE \'receiving\' END AS my_side,
            o.nickname AS other_person
        FROM ' . $table . ' x
        LEFT JOIN ' . table_name('users') . ' o ON o.id = CASE WHEN x.from_user_id = ? THEN x.to_user_id ELSE x.from_user_id END
        WHERE x.from_user_id = ? OR x.to_user_id = ? ORDER BY x.id', [$userId, $userId, $userId, $userId]);
}

/** Every photo path the other sections name, once. */
function user_data_export_files(array $sections): array
{
    $files = [];
    $add = static function (string $kind, mixed $path) use (&$files): void {
        if (is_string($path) && trim($path) !== '') {
            $files[$kind . '|' . $path] = ['kind' => $kind, 'path' => $path];
        }
    };
    $add('profile_photo', $sections['account']['avatar_path'] ?? null);
    foreach ($sections['trips'] ?? [] as $trip) {
        if ((int) ($trip['created_by_me'] ?? 0) === 1) {
            $add('trip_cover', $trip['image_path'] ?? null);
        }
    }
    foreach ($sections['expenses'] ?? [] as $expense) {
        if ((int) ($expense['paid_by_me'] ?? 0) === 1) {
            $add('receipt', $expense['receipt_path'] ?? null);
        }
    }
    foreach ($sections['quick_splits'] ?? [] as $split) {
        $add('receipt', $split['receipt_path'] ?? null);
    }
    foreach ($sections['travel_map'] ?? [] as $place) {
        if ((int) ($place['has_photo'] ?? 0) === 1) {
            // Visit photos are stored in the database row, not as a file.
            $add('visit_photo', 'travel_places/' . (int) $place['id']);
        }
    }
    foreach ($sections['feedback'] ?? [] as $feedback) {
        $add('feedback_screenshot', $feedback['screenshot_path'] ?? null);
    }
    return array_values($files);
}
