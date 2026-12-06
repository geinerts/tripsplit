<?php
declare(strict_types=1);
// The admin panel's user data export on MySQL, against the columns production had on
// 2026-12-06. Temporary tables shadow the real ones for this connection only, so the
// other suites' tables are untouched. Every section must be readable.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/../bootstrap.php';
require __DIR__ . '/../Fixtures/isolated_mysql.php';
require_once __DIR__ . '/../../lib/helpers/helper_user_data_export.php';

$pdo = isolated_test_mysql();
// The tests' table_name() adds only the prefix; production maps push_tokens to
// trip_user_push_tokens and notification_preferences to trip_user_notification_preferences.
$tables = [
    'trip_users' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, first_name VARCHAR(255) NULL, last_name VARCHAR(255) NULL, nickname VARCHAR(255) NULL, email VARCHAR(255) NULL, password_hash VARCHAR(255) NULL, has_password BIGINT NULL, credentials_required VARCHAR(255) NULL, account_status VARCHAR(255) NULL, email_verification_can_reactivate VARCHAR(255) NULL, email_verified_at DATETIME NULL, deactivated_at DATETIME NULL, deleted_at DATETIME NULL, device_token VARCHAR(255) NULL, avatar_path VARCHAR(255) NULL, bank_country_code VARCHAR(255) NULL, bank_account_holder VARCHAR(255) NULL, bank_account_number VARCHAR(255) NULL, bank_iban VARCHAR(255) NULL, bank_bic VARCHAR(255) NULL, bank_sort_code VARCHAR(255) NULL, bank_routing_number VARCHAR(255) NULL, revolut_handle VARCHAR(255) NULL, paypal_me_link VARCHAR(255) NULL, wise_pay_link VARCHAR(255) NULL, preferred_currency_code VARCHAR(255) NULL, created_at DATETIME NULL, revolut_me_link VARCHAR(255) NULL, quick_start_state VARCHAR(255) NULL, share_payment_details_with_trips VARCHAR(255) NULL, locale VARCHAR(255) NULL, guest_trip_id BIGINT NULL',
    'trip_user_identities' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, provider VARCHAR(255) NULL, provider_subject VARCHAR(255) NULL, email VARCHAR(255) NULL, email_verified BIGINT NULL, payload_json JSON NULL, provider_token_enc VARCHAR(255) NULL, last_login_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_refresh_tokens' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, token_hash VARCHAR(255) NULL, expires_at DATETIME NULL, revoked_at DATETIME NULL, last_used_at DATETIME NULL, user_agent VARCHAR(255) NULL, ip_address VARCHAR(255) NULL, created_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_push_tokens' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, provider VARCHAR(255) NULL, platform VARCHAR(255) NULL, push_token VARCHAR(255) NULL, device_uid VARCHAR(255) NULL, app_bundle VARCHAR(255) NULL, locale VARCHAR(255) NULL, is_active BIGINT NULL, last_seen_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL, session_id BIGINT NULL',
    'trip_notification_preferences' => 'user_id BIGINT NULL, in_app_banner_enabled BIGINT NULL, push_expense_added_enabled BIGINT NULL, email_trip_report_enabled BIGINT NULL, created_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_friends' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_a_id BIGINT NULL, user_b_id BIGINT NULL, requested_by BIGINT NULL, status VARCHAR(255) NULL, responded_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL, closed_by BIGINT NULL',
    'trip_trips' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, name VARCHAR(255) NULL, trip_mode VARCHAR(255) NULL, currency_code VARCHAR(255) NULL, status VARCHAR(255) NULL, created_by BIGINT NULL, date_from DATETIME NULL, date_to DATETIME NULL, image_path VARCHAR(255) NULL, ended_at DATETIME NULL, archived_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL, budget_cents BIGINT NULL, destinations_json JSON NULL',
    'trip_trip_members' => 'trip_id BIGINT NULL, user_id BIGINT NULL, role VARCHAR(255) NULL, joined_at DATETIME NULL, ready_to_settle VARCHAR(255) NULL, ready_to_settle_at DATETIME NULL',
    'trip_expenses' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, amount DOUBLE NULL, currency_code VARCHAR(255) NULL, source_amount DOUBLE NULL, fx_rate_to_trip DOUBLE NULL, category VARCHAR(255) NULL, note VARCHAR(255) NULL, split_mode VARCHAR(255) NULL, paid_by BIGINT NULL, expense_date DATETIME NULL, receipt_path VARCHAR(255) NULL, created_at DATETIME NULL, updated_at DATETIME NULL, subcategory VARCHAR(255) NULL, is_personal BIGINT NULL',
    'trip_expense_participants' => 'expense_id BIGINT NULL, user_id BIGINT NULL, owed_cents BIGINT NULL, split_value DOUBLE NULL',
    'trip_expense_comments' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, expense_id BIGINT NULL, trip_id BIGINT NULL, user_id BIGINT NULL, parent_comment_id BIGINT NULL, body VARCHAR(255) NULL, created_at DATETIME NULL',
    'trip_expense_reactions' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, expense_id BIGINT NULL, trip_id BIGINT NULL, user_id BIGINT NULL, emoji VARCHAR(255) NULL, created_at DATETIME NULL',
    'trip_expense_comment_reactions' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, comment_id BIGINT NULL, expense_id BIGINT NULL, trip_id BIGINT NULL, user_id BIGINT NULL, emoji VARCHAR(255) NULL, created_at DATETIME NULL',
    'trip_settlements' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, from_user_id BIGINT NULL, to_user_id BIGINT NULL, amount_cents BIGINT NULL, status VARCHAR(255) NULL, marked_sent_by VARCHAR(255) NULL, marked_sent_at DATETIME NULL, confirmed_by VARCHAR(255) NULL, confirmed_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_payments' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, from_user_id BIGINT NULL, to_user_id BIGINT NULL, amount_cents BIGINT NULL, status VARCHAR(255) NULL, note VARCHAR(255) NULL, requester_user_id BIGINT NULL, share_payment_details VARCHAR(255) NULL, requested_at DATETIME NULL, marked_sent_by VARCHAR(255) NULL, marked_sent_at DATETIME NULL, confirmed_by VARCHAR(255) NULL, confirmed_at DATETIME NULL, cancelled_by VARCHAR(255) NULL, cancelled_at DATETIME NULL, cancel_reason VARCHAR(255) NULL, created_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_trip_invites' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, created_by BIGINT NULL, invite_code VARCHAR(255) NULL, expires_at DATETIME NULL, revoked_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL, target_user_id BIGINT NULL, response VARCHAR(255) NULL',
    'trip_quick_splits' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, created_by BIGINT NULL, amount_cents BIGINT NULL, currency_code VARCHAR(255) NULL, category VARCHAR(255) NULL, subcategory VARCHAR(255) NULL, note VARCHAR(255) NULL, split_mode VARCHAR(255) NULL, split_date DATETIME NULL, receipt_path VARCHAR(255) NULL, client_mutation_id BIGINT NULL, moved_trip_id BIGINT NULL, moved_expense_id BIGINT NULL, moved_at DATETIME NULL, created_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_quick_split_people' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, quick_split_id BIGINT NULL, position BIGINT NULL, user_id BIGINT NULL, name VARCHAR(255) NULL, is_payer BIGINT NULL, owed_cents BIGINT NULL, split_value DOUBLE NULL',
    'trip_quick_split_items' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, quick_split_id BIGINT NULL, position BIGINT NULL, name VARCHAR(255) NULL, amount_cents BIGINT NULL, is_extra BIGINT NULL',
    'trip_quick_split_shares' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, quick_split_id BIGINT NULL, token_salt VARCHAR(255) NULL, token_hash VARCHAR(255) NULL, show_receipt BIGINT NULL, created_by BIGINT NULL, created_at DATETIME NULL, expires_at DATETIME NULL, revoked_at DATETIME NULL',
    'trip_travel_places' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, place_key VARCHAR(255) NULL, city VARCHAR(255) NULL, region VARCHAR(255) NULL, country VARCHAR(255) NULL, country_code VARCHAR(255) NULL, latitude DOUBLE NULL, longitude DOUBLE NULL, visited_on DATETIME NULL, created_at DATETIME NULL, trip_id BIGINT NULL, source_key VARCHAR(255) NULL, trip_name VARCHAR(255) NULL, title VARCHAR(255) NULL, photo_data MEDIUMBLOB NULL, photo_source VARCHAR(255) NULL, photo_version VARCHAR(255) NULL',
    'trip_live_locations' => 'trip_id BIGINT NULL, user_id BIGINT NULL, session_token VARCHAR(255) NULL, expires_at DATETIME NULL, latitude DOUBLE NULL, longitude DOUBLE NULL, accuracy_m DOUBLE NULL, observed_at DATETIME NULL, updated_at DATETIME NULL',
    'trip_ai_scans' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, request_id BIGINT NULL, receipt_path VARCHAR(255) NULL, image_sha256 VARCHAR(255) NULL, status VARCHAR(255) NULL, model VARCHAR(255) NULL, reserved_microusd VARCHAR(255) NULL, cost_microusd BIGINT NULL, input_tokens VARCHAR(255) NULL, output_tokens VARCHAR(255) NULL, duration_ms VARCHAR(255) NULL, error_code VARCHAR(255) NULL, result_json JSON NULL, budget_hour VARCHAR(255) NULL, budget_day VARCHAR(255) NULL, budget_month VARCHAR(255) NULL, created_at DATETIME NULL, finished_at DATETIME NULL',
    'trip_premium_grants' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, partner_id BIGINT NULL, source VARCHAR(255) NULL, starts_at DATETIME NULL, ends_at DATETIME NULL, reason VARCHAR(255) NULL, revoked_at DATETIME NULL, version VARCHAR(255) NULL, created_at DATETIME NULL',
    'trip_user_features' => 'user_id BIGINT NULL, flag_key VARCHAR(255) NULL, granted_at DATETIME NULL, granted_by_admin_id BIGINT NULL',
    'trip_feedback' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, trip_id BIGINT NULL, type VARCHAR(255) NULL, status VARCHAR(255) NULL, note VARCHAR(255) NULL, screenshot_path VARCHAR(255) NULL, screenshot_size VARCHAR(255) NULL, app_platform VARCHAR(255) NULL, app_version VARCHAR(255) NULL, build_number VARCHAR(255) NULL, locale VARCHAR(255) NULL, context_json JSON NULL, archived_at DATETIME NULL, archived_comment VARCHAR(255) NULL, archived_by_admin VARCHAR(255) NULL, updated_at DATETIME NULL, created_at DATETIME NULL',
    'trip_email_change_requests' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NULL, old_email VARCHAR(255) NULL, new_email VARCHAR(255) NULL, verify_token_hash VARCHAR(255) NULL, cancel_token_hash VARCHAR(255) NULL, expires_at DATETIME NULL, verified_at DATETIME NULL, cancelled_at DATETIME NULL, consumed_at DATETIME NULL, created_at DATETIME NULL',
    'trip_notifications' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, user_id BIGINT NULL, type VARCHAR(255) NULL, title VARCHAR(255) NULL, body VARCHAR(255) NULL, payload_json JSON NULL, is_read BIGINT NULL, read_at DATETIME NULL, created_at DATETIME NULL',
    'trip_app_events' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, user_id BIGINT NULL, event_type VARCHAR(255) NULL, entity_type VARCHAR(255) NULL, entity_id BIGINT NULL, payload_json JSON NULL, created_at DATETIME NULL',
    'trip_report_deliveries' => 'id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, trip_id BIGINT NULL, user_id BIGINT NULL, status VARCHAR(255) NULL, attempts VARCHAR(255) NULL, next_attempt_at DATETIME NULL, created_at DATETIME NULL, finished_at DATETIME NULL',
];
foreach ($tables as $table => $columns) {
    $pdo->exec("CREATE TEMPORARY TABLE {$table} ({$columns})");
}
$pdo->exec("INSERT INTO trip_users (id, nickname, email, password_hash, account_status, avatar_path) VALUES
    (1, 'Anna', 'anna@example.invalid', 'SECRET-HASH', 'active', 'avatars/1.webp'),
    (2, 'Juris', 'juris@example.invalid', 'SECRET-OTHER', 'active', NULL)");
$seed = [
    "INSERT INTO trip_user_identities (user_id, provider, provider_subject) VALUES (1, 'google', 'SECRET-SUBJECT')",
    "INSERT INTO trip_refresh_tokens (user_id, token_hash, created_at) VALUES (1, 'SECRET-TOKEN', '2026-12-01')",
    "INSERT INTO trip_push_tokens (user_id, provider, platform, push_token) VALUES (1, 'fcm', 'android', 'SECRET-PUSH')",
    "INSERT INTO trip_notification_preferences (user_id, push_expense_added_enabled) VALUES (1, 1)",
    "INSERT INTO trip_friends (user_a_id, user_b_id, requested_by, status) VALUES (2, 1, 2, 'accepted')",
    "INSERT INTO trip_trips (id, name, created_by, destinations_json) VALUES (10, 'Albania', 1, '[{\"city\": \"Berat\"}]')",
    "INSERT INTO trip_trip_members (trip_id, user_id, role) VALUES (10, 1, 'owner')",
    "INSERT INTO trip_expenses (id, trip_id, amount, paid_by) VALUES (100, 10, 60, 1)",
    "INSERT INTO trip_expense_participants (expense_id, user_id, owed_cents) VALUES (100, 1, 6000)",
    "INSERT INTO trip_expense_comments (expense_id, trip_id, user_id, body) VALUES (100, 10, 1, 'Nice')",
    "INSERT INTO trip_expense_reactions (expense_id, trip_id, user_id, emoji) VALUES (100, 10, 1, 'x')",
    "INSERT INTO trip_expense_comment_reactions (comment_id, expense_id, trip_id, user_id, emoji) VALUES (1, 100, 10, 1, 'y')",
    "INSERT INTO trip_settlements (trip_id, from_user_id, to_user_id, amount_cents) VALUES (10, 1, 2, 100)",
    "INSERT INTO trip_payments (trip_id, from_user_id, to_user_id, amount_cents) VALUES (10, 2, 1, 100)",
    "INSERT INTO trip_trip_invites (trip_id, created_by, target_user_id) VALUES (10, 1, 2)",
    "INSERT INTO trip_quick_splits (id, created_by, amount_cents) VALUES (7, 1, 2000)",
    "INSERT INTO trip_quick_split_people (quick_split_id, position, name) VALUES (7, 0, 'Anna')",
    "INSERT INTO trip_quick_split_items (quick_split_id, position, name, amount_cents) VALUES (7, 0, 'Pizza', 2000)",
    "INSERT INTO trip_quick_split_shares (quick_split_id, token_hash, show_receipt) VALUES (7, 'SECRET-SHARE', 0)",
    "INSERT INTO trip_travel_places (user_id, title, photo_data) VALUES (1, 'Berat', 'jpeg')",
    "INSERT INTO trip_live_locations (trip_id, user_id, session_token, latitude) VALUES (10, 1, 'SECRET-LIVE', 41.3)",
    "INSERT INTO trip_ai_scans (user_id, status, result_json) VALUES (1, 'done', '{\"x\": \"SECRET-RESULT\"}')",
    "INSERT INTO trip_premium_grants (user_id, source) VALUES (1, 'admin')",
    "INSERT INTO trip_user_features (user_id, flag_key) VALUES (1, 'year_summary')",
    "INSERT INTO trip_feedback (user_id, type, note) VALUES (1, 'bug', 'Broken')",
    "INSERT INTO trip_email_change_requests (user_id, old_email, new_email, verify_token_hash) VALUES (1, 'a', 'b', 'SECRET-VERIFY')",
    "INSERT INTO trip_notifications (trip_id, user_id, type, title) VALUES (10, 1, 'expense', 'New expense')",
    "INSERT INTO trip_app_events (user_id, event_type, payload_json) VALUES (1, 'email.sent', '{\"kind\": \"verification\"}')",
    "INSERT INTO trip_app_events (user_id, event_type, payload_json) VALUES (1, 'trip.created', '{\"x\": \"SECRET-PAYLOAD\"}')",
    "INSERT INTO trip_report_deliveries (trip_id, user_id, status) VALUES (10, 1, 'sent')",
];
foreach ($seed as $sql) {
    $pdo->exec($sql);
}

$export = user_data_export($pdo, 1, gmmktime(12, 0, 0, 12, 6, 2026));
if (!is_array($export) || $export['export']['unavailable_sections'] !== []) {
    throw new RuntimeException('Sections unreadable on MySQL: ' . json_encode($export['export']['unavailable_sections'] ?? null));
}
foreach ($export as $name => $section) {
    if ($name !== 'export' && $name !== 'payment_details' && ($section === null || $section === [])) {
        throw new RuntimeException("Section {$name} is empty although the user has data there.");
    }
}
$json = json_encode($export, JSON_THROW_ON_ERROR | JSON_INVALID_UTF8_SUBSTITUTE);
if (str_contains($json, 'SECRET-')) {
    throw new RuntimeException('A secret column reached the export.');
}
// MySQL returns JSON columns and integers in its own way; the reader gets a list and true/false.
if (($export['trips'][0]['destinations'][0]['city'] ?? null) !== 'Berat') {
    throw new RuntimeException('Trip destinations must be a list: ' . json_encode($export['trips'][0]));
}
if ($export['trips'][0]['created_by_me'] !== true || $export['expenses'][0]['paid_by_me'] !== true
    || $export['notification_settings']['push_expense_added_enabled'] !== true
    || $export['quick_splits'][0]['share_links'][0]['show_receipt'] !== false) {
    throw new RuntimeException('Yes/no fields must be true or false on MySQL.');
}
if (user_data_export($pdo, 3, time()) !== null) {
    throw new RuntimeException('An unknown user must have no export.');
}
echo "PASS: user data export reads every section on MySQL\n";
