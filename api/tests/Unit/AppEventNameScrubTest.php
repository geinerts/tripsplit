<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/helpers/helper_app_event_names.php';

/** Erasing an account replaces its name in member events of the activity feed. */
final class AppEventNameScrubTest extends TestCase
{
    public function test_only_the_erased_members_names_are_replaced(): void
    {
        $pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
        $pdo->exec('CREATE TABLE trip_app_events (id INTEGER PRIMARY KEY, event_type TEXT, payload_json TEXT)');
        $insert = $pdo->prepare('INSERT INTO trip_app_events (event_type, payload_json) VALUES (?, ?)');
        $events = [
            ['trip.member_removed', ['removed_user_id' => 7, 'removed_user_name' => 'Anna Bērziņa']],
            ['trip.member_left', ['left_user_id' => 7, 'left_user_name' => 'Anna Bērziņa']],
            ['trip.member_role_updated', ['target_user_id' => 7, 'target_user_name' => 'Anna Bērziņa', 'role' => 'admin']],
            ['trip.member_removed', ['removed_user_id' => 8, 'removed_user_name' => 'Jānis Ozols']],
            ['expense.created', ['removed_user_id' => 7, 'note' => 'Dinner']],
        ];
        foreach ($events as [$type, $payload]) {
            $insert->execute([$type, json_encode($payload, JSON_UNESCAPED_UNICODE)]);
        }

        app_events_scrub_user_names_in_payloads($pdo, 7);

        $rows = array_map(
            static fn (string $json): array => json_decode($json, true),
            $pdo->query('SELECT payload_json FROM trip_app_events ORDER BY id')->fetchAll(PDO::FETCH_COLUMN)
        );
        self::assertSame('Deleted User', $rows[0]['removed_user_name']);
        self::assertSame('Deleted User', $rows[1]['left_user_name']);
        self::assertSame('Deleted User', $rows[2]['target_user_name']);
        self::assertSame('admin', $rows[2]['role']);
        self::assertSame(7, $rows[0]['removed_user_id']);
        // Another member and other event types are untouched.
        self::assertSame('Jānis Ozols', $rows[3]['removed_user_name']);
        self::assertSame(['removed_user_id' => 7, 'note' => 'Dinner'], $rows[4]);
    }
}
