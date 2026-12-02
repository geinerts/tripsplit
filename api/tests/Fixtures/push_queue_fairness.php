<?php
declare(strict_types=1);
// The push queue skips people without a device and serves recipients fairly
// (push_queue.php). SQLite stands in for MySQL; both support window functions.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/../../lib/helpers/push/push_queue.php';
require __DIR__ . '/../../lib/helpers/push/push_tokens.php';
// Before the session column migration: tokens are account-wide.
function push_table_column_available(PDO $pdo, string $table, string $column): bool { return false; }
function table_name(string $key): string { return 'trip_' . $key; }
function push_notifications_enabled(): bool { return true; }
function push_queue_table_available(PDO $pdo): bool { return true; }
function push_tokens_table_available(PDO $pdo): bool { return true; }
function push_delivery_limit(): int { return 100; }

$options = [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC];
// The queue INSERT uses MySQL's UTC_TIMESTAMP(), which SQLite lacks.
$utcNow = static fn (): string => gmdate('Y-m-d H:i:s');
if (class_exists('Pdo\\Sqlite')) {
    $pdo = new Pdo\Sqlite('sqlite::memory:', null, null, $options);
    $pdo->createFunction('UTC_TIMESTAMP', $utcNow, 0);
} else {
    $pdo = new PDO('sqlite::memory:', null, null, $options);
    $pdo->sqliteCreateFunction('UTC_TIMESTAMP', $utcNow, 0);
}
$pdo->exec('CREATE TABLE trip_push_tokens (id INTEGER PRIMARY KEY, user_id INT, is_active INT)');
$pdo->exec('CREATE TABLE trip_push_queue (id INTEGER PRIMARY KEY AUTOINCREMENT, notification_id INT, user_id INT,
    trip_id INT, type TEXT, title TEXT, body TEXT, payload_json TEXT, status TEXT, attempts INT,
    next_attempt_at DATETIME)');
// Users 1-3 have a device; user 4's only token is switched off; user 5 has none.
$pdo->exec('INSERT INTO trip_push_tokens (user_id, is_active) VALUES (1, 1), (2, 1), (3, 1), (4, 0)');

$out = [];
foreach ([4, 5] as $userId) {
    queue_push_notification($pdo, $userId, 1, 'expense_added', 'T', 'B');
}
$out['queued_without_device'] = (int) $pdo->query('SELECT COUNT(*) FROM trip_push_queue')->fetchColumn();

// User 1 floods the queue first; users 2 and 3 queue one push each afterwards.
for ($i = 0; $i < 150; $i++) {
    queue_push_notification($pdo, 1, 1, 'expense_added', 'T', 'B');
}
queue_push_notification($pdo, 2, 1, 'expense_added', 'T', 'B');
queue_push_notification($pdo, 3, 1, 'expense_added', 'T', 'B');
// A push waiting for its retry time is not due yet.
$pdo->exec("UPDATE trip_push_queue SET next_attempt_at = '2999-01-01 00:00:00' WHERE id = 2");

// User 1 stopped at the per-person cap; users 2 and 3 were still queued.
$out['user1_rows'] = (int) $pdo->query('SELECT COUNT(*) FROM trip_push_queue WHERE user_id = 1')->fetchColumn();
$batch = process_push_queue($pdo, ['dry_run' => true, 'limit' => 5]);
$out['first_batch_users'] = array_column($batch['rows'], 'user_id');
$out['first_batch_ids'] = array_column($batch['rows'], 'queue_id');
echo json_encode($out, JSON_THROW_ON_ERROR);
