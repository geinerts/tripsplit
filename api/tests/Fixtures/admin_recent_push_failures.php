<?php
declare(strict_types=1);
// The Today card counts only push failures from the last 7 days (overview.php).
// SQLite stands in for MySQL.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
function table_name(string $key): string { return 'trip_' . $key; }
require __DIR__ . '/../../lib/actions/admin_panel/overview.php';

$pdo = new PDO('sqlite::memory:', null, null,
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]);
$pdo->exec('CREATE TABLE trip_push_queue (id INTEGER PRIMARY KEY, status TEXT, updated_at DATETIME)');
$now = '2026-12-05 12:00:00';
$rows = [
    ['failed', '2026-11-13 08:00:00'], // old, like the failures of 13 November
    ['failed', '2026-11-13 08:00:01'],
    ['failed', '2026-12-04 09:00:00'], // recent
    ['dead', '2026-12-05 11:00:00'],   // recent
    ['failed', '2026-11-28 12:00:00'], // exactly 7 days ago counts
    ['sent', '2026-12-05 11:30:00'],
    ['pending', '2026-12-05 11:30:00'],
];
$stmt = $pdo->prepare('INSERT INTO trip_push_queue (status, updated_at) VALUES (?, ?)');
foreach ($rows as $row) {
    $stmt->execute($row);
}
$empty = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$empty->exec('CREATE TABLE trip_push_queue (id INTEGER PRIMARY KEY, status TEXT, updated_at DATETIME)');

echo json_encode([
    'recent' => admin_recent_push_failures($pdo, $now),
    'empty' => admin_recent_push_failures($empty, $now),
], JSON_THROW_ON_ERROR);
