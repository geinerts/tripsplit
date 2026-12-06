<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/helpers/helper_user_data_export.php';

/** The admin panel's copy of one user's personal data (GDPR access and portability). */
final class UserDataExportTest extends TestCase
{
    private PDO $pdo;

    protected function setUp(): void
    {
        $this->pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
        foreach ([
            'CREATE TABLE trip_users (id INTEGER PRIMARY KEY, first_name TEXT, last_name TEXT, nickname TEXT, email TEXT,
                password_hash TEXT, has_password INT, credentials_required INT, account_status TEXT, email_verified_at TEXT,
                deactivated_at TEXT, deleted_at TEXT, device_token TEXT, avatar_path TEXT, bank_iban TEXT, revolut_handle TEXT,
                preferred_currency_code TEXT, locale TEXT, guest_trip_id INT, created_at TEXT)',
            'CREATE TABLE trip_user_identities (id INTEGER PRIMARY KEY, user_id INT, provider TEXT, provider_subject TEXT, email TEXT,
                email_verified INT, payload_json TEXT, provider_token_enc TEXT, last_login_at TEXT, created_at TEXT)',
            'CREATE TABLE trip_refresh_tokens (id INTEGER PRIMARY KEY, user_id INT, token_hash TEXT, expires_at TEXT, revoked_at TEXT,
                last_used_at TEXT, user_agent TEXT, ip_address TEXT, created_at TEXT)',
            'CREATE TABLE trip_friends (id INTEGER PRIMARY KEY, user_a_id INT, user_b_id INT, requested_by INT, status TEXT,
                responded_at TEXT, created_at TEXT)',
            'CREATE TABLE trip_trips (id INTEGER PRIMARY KEY, name TEXT, trip_mode TEXT, currency_code TEXT, status TEXT, created_by INT,
                date_from TEXT, date_to TEXT, image_path TEXT, ended_at TEXT, archived_at TEXT, created_at TEXT, budget_cents INT,
                destinations_json TEXT)',
            'CREATE TABLE trip_trip_members (trip_id INT, user_id INT, role TEXT, joined_at TEXT)',
            'CREATE TABLE trip_expenses (id INTEGER PRIMARY KEY, trip_id INT, amount REAL, currency_code TEXT, source_amount REAL,
                fx_rate_to_trip REAL, category TEXT, subcategory TEXT, note TEXT, split_mode TEXT, paid_by INT, expense_date TEXT,
                receipt_path TEXT, is_personal INT, created_at TEXT, updated_at TEXT)',
            'CREATE TABLE trip_expense_participants (expense_id INT, user_id INT, owed_cents INT, split_value REAL)',
            'CREATE TABLE trip_settlements (id INTEGER PRIMARY KEY, trip_id INT, from_user_id INT, to_user_id INT, amount_cents INT,
                status TEXT, marked_sent_at TEXT, confirmed_at TEXT, created_at TEXT, updated_at TEXT)',
            'CREATE TABLE trip_quick_splits (id INTEGER PRIMARY KEY, created_by INT, amount_cents INT, currency_code TEXT, category TEXT,
                subcategory TEXT, note TEXT, split_mode TEXT, split_date TEXT, receipt_path TEXT, moved_trip_id INT, created_at TEXT,
                updated_at TEXT)',
            'CREATE TABLE trip_quick_split_people (id INTEGER PRIMARY KEY, quick_split_id INT, position INT, user_id INT, name TEXT,
                is_payer INT, owed_cents INT)',
            'CREATE TABLE trip_quick_split_items (id INTEGER PRIMARY KEY, quick_split_id INT, position INT, name TEXT, amount_cents INT,
                is_extra INT)',
            'CREATE TABLE trip_quick_split_shares (id INTEGER PRIMARY KEY, quick_split_id INT, token_hash TEXT, show_receipt INT,
                created_at TEXT, expires_at TEXT, revoked_at TEXT)',
            'CREATE TABLE trip_travel_places (id INTEGER PRIMARY KEY, user_id INT, title TEXT, city TEXT, region TEXT, country TEXT,
                country_code TEXT, latitude REAL, longitude REAL, visited_on TEXT, trip_id INT, trip_name TEXT, photo_data BLOB,
                photo_source TEXT, created_at TEXT)',
            'CREATE TABLE trip_app_events (id INTEGER PRIMARY KEY, trip_id INT, user_id INT, event_type TEXT, entity_type TEXT,
                entity_id INT, payload_json TEXT, created_at TEXT)',
        ] as $ddl) {
            $this->pdo->exec($ddl);
        }
        $this->pdo->exec("INSERT INTO trip_users (id, first_name, last_name, nickname, email, password_hash, has_password,
            account_status, device_token, avatar_path, bank_iban, revolut_handle, locale, created_at) VALUES
            (1, 'Anna', 'Berzina', 'Anna', 'anna@example.invalid', 'SECRET-HASH', 1, 'active', 'SECRET-DEVICE',
             'avatars/1.webp', 'LV00TEST', '@anna', 'lv', '2026-01-01 10:00:00'),
            (2, 'Juris', 'K', 'Juris', 'juris@example.invalid', 'OTHER-HASH', 1, 'active', 'OTHER-DEVICE', 'avatars/2.webp', NULL, NULL,
             'lv', '2026-01-02 10:00:00')");
        $this->pdo->exec("INSERT INTO trip_user_identities VALUES (1, 1, 'apple', 'SECRET-SUBJECT', 'anna@example.invalid', 1,
            '{\"raw\":\"SECRET-PAYLOAD\"}', 'SECRET-PROVIDER-TOKEN', '2026-02-01', '2026-01-01')");
        $this->pdo->exec("INSERT INTO trip_refresh_tokens VALUES (1, 1, 'SECRET-REFRESH', '2026-12-31', NULL, '2026-12-05',
            'Splyto/1.1 iOS', '203.0.113.5', '2026-12-01')");
        $this->pdo->exec("INSERT INTO trip_friends VALUES (1, 1, 2, 2, 'accepted', '2026-03-01', '2026-02-28')");
        $this->pdo->exec("INSERT INTO trip_trips (id, name, trip_mode, currency_code, status, created_by, image_path, created_at) VALUES
            (10, 'Albania', 'group', 'EUR', 'active', 1, 'trips/10.webp', '2026-11-01'),
            (11, 'Their trip', 'group', 'EUR', 'active', 2, 'trips/11.webp', '2026-11-02')");
        $this->pdo->exec("INSERT INTO trip_trip_members VALUES (10, 1, 'owner', '2026-11-01'), (10, 2, 'member', '2026-11-01'),
            (11, 2, 'owner', '2026-11-02')");
        $this->pdo->exec("INSERT INTO trip_expenses (id, trip_id, amount, currency_code, category, note, paid_by, expense_date,
            receipt_path, is_personal) VALUES
            (100, 10, 60, 'EUR', 'food', 'Dinner', 1, '2026-11-03', 'receipts/100.webp', 0),
            (101, 10, 30, 'EUR', 'taxi', 'Taxi', 2, '2026-11-04', 'receipts/101.webp', 0),
            (102, 11, 99, 'EUR', 'hotel', 'Not Anna''s', 2, '2026-11-05', 'receipts/102.webp', 0)");
        $this->pdo->exec('INSERT INTO trip_expense_participants VALUES (100, 1, 3000, NULL), (100, 2, 3000, NULL),
            (101, 1, 1500, NULL), (101, 2, 1500, NULL), (102, 2, 9900, NULL)');
        $this->pdo->exec("INSERT INTO trip_settlements VALUES (1, 10, 2, 1, 1500, 'pending', NULL, NULL, '2026-11-06', NULL)");
        $this->pdo->exec("INSERT INTO trip_quick_splits (id, created_by, amount_cents, currency_code, receipt_path, created_at)
            VALUES (7, 1, 2000, 'EUR', 'quick/7.webp', '2026-11-07')");
        $this->pdo->exec("INSERT INTO trip_quick_split_people VALUES (1, 7, 0, 1, 'Anna', 1, 1000), (2, 7, 1, NULL, 'Guest', 0, 1000)");
        $this->pdo->exec("INSERT INTO trip_quick_split_shares VALUES (1, 7, 'SECRET-SHARE', 0, '2026-11-07', '2027-02-05', NULL)");
        $this->pdo->exec("INSERT INTO trip_travel_places (id, user_id, title, country_code, photo_data, created_at) VALUES
            (5, 1, 'Berat', 'AL', X'FFD8', '2026-11-08'), (6, 1, 'Tirana', 'AL', NULL, '2026-11-08')");
        $this->pdo->exec("INSERT INTO trip_app_events (user_id, event_type, entity_type, payload_json, created_at) VALUES
            (1, 'email.sent', 'email', '{\"kind\":\"verification\",\"provider_id\":\"abc\"}', '2026-12-01'),
            (1, 'email.failed', 'email', '{\"kind\":\"password_reset\",\"reason\":\"network\"}', '2026-12-02'),
            (1, 'expense.created', 'expense', '{\"name\":\"Juris\"}', '2026-11-03'),
            (2, 'expense.created', 'expense', NULL, '2026-11-04')");
    }

    private function export(): array
    {
        $export = user_data_export($this->pdo, 1, (int) strtotime('2026-12-06 12:00:00 UTC'));
        self::assertIsArray($export);
        return $export;
    }

    public function test_the_export_holds_the_users_own_records(): void
    {
        $e = $this->export();
        self::assertSame('splyto-user-data-export', $e['export']['format']);
        self::assertSame('2026-12-06T12:00:00Z', $e['export']['generated_at']);
        self::assertSame('anna@example.invalid', $e['account']['email']);
        self::assertSame('lv', $e['account']['locale']);
        self::assertSame(['bank_iban' => 'LV00TEST', 'revolut_handle' => '@anna'], $e['payment_details']);
        self::assertSame('apple', $e['sign_in_methods'][0]['provider']);
        self::assertSame(2, $e['export']['version']);
        self::assertSame('203.0.113.5', $e['sign_in_tokens'][0]['ip_address']);
        self::assertArrayNotHasKey('sessions', $e);
        self::assertSame('Juris', $e['friends'][0]['friend_nickname']);
        self::assertFalse($e['friends'][0]['requested_by_me']);
        self::assertSame([10], array_map('intval', array_column($e['trips'], 'id')));

        // Expenses Anna paid or takes part in; never another trip's.
        self::assertSame([100, 101], array_map('intval', array_column($e['expenses'], 'id')));
        self::assertTrue($e['expenses'][0]['paid_by_me']);
        self::assertFalse($e['expenses'][1]['paid_by_me']);
        self::assertFalse($e['expenses'][0]['is_personal']);
        self::assertSame('Juris', $e['expenses'][1]['paid_by_nickname']);
        self::assertSame(1500, (int) $e['expenses'][1]['my_share_cents']);

        self::assertSame('receiving', $e['settlements'][0]['my_side']);
        self::assertSame('Juris', $e['settlements'][0]['other_person']);
        self::assertSame(['Anna', 'Guest'], array_column($e['quick_splits'][0]['people'], 'name'));
        self::assertSame([true, false], array_column($e['travel_map'], 'has_photo'));
        self::assertSame([true, false], array_column($e['quick_splits'][0]['people'], 'is_payer'));
        self::assertFalse($e['quick_splits'][0]['share_links'][0]['show_receipt']);
        self::assertTrue($e['sign_in_methods'][0]['email_verified']);

        self::assertSame([
            ['kind' => 'verification', 'accepted_by_provider' => true, 'at' => '2026-12-01'],
            ['kind' => 'password_reset', 'accepted_by_provider' => false, 'at' => '2026-12-02'],
        ], $e['emails_sent']);
        self::assertSame(['expense.created'], array_column($e['activity'], 'event_type'));
        self::assertArrayNotHasKey('payload_json', $e['activity'][0]);
    }

    public function test_trip_destinations_are_a_list_not_json_text(): void
    {
        $this->pdo->exec("UPDATE trip_trips SET destinations_json = '[{\"city\":\"Berat\",\"country_code\":\"AL\"}]' WHERE id = 10");
        $trip = $this->export()['trips'][0];
        self::assertArrayNotHasKey('destinations_json', $trip);
        self::assertSame([['city' => 'Berat', 'country_code' => 'AL']], $trip['destinations']);
        self::assertTrue($trip['created_by_me']);

        $this->pdo->exec("UPDATE trip_trips SET destinations_json = NULL WHERE id = 10");
        self::assertNull($this->export()['trips'][0]['destinations']);
    }

    public function test_yes_no_fields_keep_null_and_leave_numbers_alone(): void
    {
        self::assertSame(
            ['has_password' => null, 'is_read' => false, 'amount_cents' => 1, 'note' => '1', 'push_x_enabled' => true],
            user_data_export_booleans(['has_password' => null, 'is_read' => '0', 'amount_cents' => 1, 'note' => '1', 'push_x_enabled' => 1])
        );
    }

    public function test_photos_are_listed_not_included(): void
    {
        self::assertSame([
            ['kind' => 'profile_photo', 'path' => 'avatars/1.webp'],
            ['kind' => 'trip_cover', 'path' => 'trips/10.webp'],
            ['kind' => 'receipt', 'path' => 'receipts/100.webp'],
            ['kind' => 'receipt', 'path' => 'quick/7.webp'],
            ['kind' => 'visit_photo', 'path' => 'travel_places/5'],
        ], $this->export()['files']);
    }

    public function test_secrets_and_other_peoples_data_stay_out(): void
    {
        $json = json_encode($this->export(), JSON_THROW_ON_ERROR | JSON_INVALID_UTF8_SUBSTITUTE);
        foreach (['SECRET-', 'OTHER-HASH', 'OTHER-DEVICE', 'juris@example.invalid', 'avatars/2.webp', "Not Anna", 'trips/11.webp'] as $secret) {
            self::assertStringNotContainsString($secret, $json, $secret);
        }
    }

    public function test_a_missing_table_is_named_instead_of_failing_the_export(): void
    {
        $e = $this->export();
        foreach (['notifications', 'payment_requests', 'devices', 'feedback', 'expense_comments'] as $missing) {
            self::assertContains($missing, $e['export']['unavailable_sections']);
            self::assertNull($e[$missing]);
        }
        self::assertNotContains('expenses', $e['export']['unavailable_sections']);
        self::assertSame([], $e['export']['truncated_sections']);
    }

    public function test_an_unknown_user_has_no_export(): void
    {
        self::assertNull(user_data_export($this->pdo, 99, time()));
    }
}
