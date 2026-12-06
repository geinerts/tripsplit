<?php
declare(strict_types=1);
// Account email records (app events email.sent / email.failed) are kept 30 days and
// removed with the account. Runs on the isolated MySQL test database.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/../bootstrap.php';
require __DIR__ . '/../Fixtures/isolated_mysql.php';
require_once __DIR__ . '/../../lib/helpers/helper_app_events.php';
require_once __DIR__ . '/../../lib/helpers/helper_account_email_records.php';

$pdo = isolated_test_mysql();
$table = table_name('app_events');
$pdo->exec("DROP TABLE IF EXISTS {$table}");
$pdo->exec("CREATE TABLE {$table} (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    trip_id INT UNSIGNED NULL,
    user_id INT UNSIGNED NULL,
    event_type VARCHAR(64) NOT NULL,
    entity_type VARCHAR(32) NULL,
    entity_id BIGINT UNSIGNED NULL,
    payload_json JSON NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_app_events_type_created (event_type, created_at)
)");

$now = gmmktime(12, 0, 0, 12, 6, 2026);
$at = static fn(int $days): string => gmdate('Y-m-d H:i:s', $now - $days * 86_400);
$insert = $pdo->prepare("INSERT INTO {$table} (user_id, event_type, entity_type, created_at) VALUES (?, ?, ?, ?)");
foreach ([
    [1, 'email.sent', 'email', $at(31)],      // old: removed
    [1, 'email.failed', 'email', $at(45)],    // old: removed
    [1, 'email.sent', 'email', $at(29)],      // recent: kept
    [1, 'trip.created', 'trip', $at(400)],    // not an email record: kept
    [2, 'email.sent', 'email', $at(2)],       // other user, recent
    [2, 'email.failed', 'email', $at(1)],
    [2, 'member.joined', 'trip', $at(1)],
] as $row) {
    $insert->execute($row);
}
$types = static fn(): array => $pdo->query("SELECT user_id, event_type FROM {$table} ORDER BY id")->fetchAll(PDO::FETCH_NUM);

if (purge_old_account_emails($pdo, $now, true) !== 2 || count($types()) !== 7) {
    throw new RuntimeException('A dry run must count the two old records and remove nothing.');
}
if (purge_old_account_emails($pdo, $now) !== 2) {
    throw new RuntimeException('Expected two old email records to be removed.');
}
$expected = [[1, 'email.sent'], [1, 'trip.created'], [2, 'email.sent'], [2, 'email.failed'], [2, 'member.joined']];
if ($types() !== $expected) {
    throw new RuntimeException('Unexpected records after the purge: ' . json_encode($types()));
}

delete_account_emails($pdo, 2);
$expected = [[1, 'email.sent'], [1, 'trip.created'], [2, 'member.joined']];
if ($types() !== $expected) {
    throw new RuntimeException('An erased account must lose only its email records: ' . json_encode($types()));
}
$pdo->exec("DROP TABLE {$table}");
echo "PASS: account email records are kept 30 days and removed with the account\n";
