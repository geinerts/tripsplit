<?php
declare(strict_types=1);
// Toggling a settlement between sent and not sent must not flood the other side
// with notifications (docs/api/settlement-status.md). Real handlers on SQLite.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/../../lib/actions/settlements/settlements_core.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_algorithm.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_balance.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_payload.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_actions.php';
require __DIR__ . '/../../lib/helpers/helper_validation.php';
require __DIR__ . '/trip_invitations.php';
if (!function_exists('format_cents_with_currency')) {
    function format_cents_with_currency(int $cents, string $currency): string { return number_format($cents / 100, 2) . ' ' . $currency; }
}
if (!function_exists('trip_currency_code_from_trip')) {
    function trip_currency_code_from_trip(array $trip): string { return (string) ($trip['currency_code'] ?? 'EUR'); }
}
if (!function_exists('trip_guest_ids_for_actor')) require_once __DIR__ . '/../../lib/helpers/helper_trip_guests.php';

$assertions = 0;
$pdo = invitation_test_setup(false);
$pdo->exec('ALTER TABLE trip_users ADD COLUMN created_at TIMESTAMP');
$pdo->exec('ALTER TABLE trip_trip_members ADD COLUMN joined_at TIMESTAMP');
$pdo->exec('ALTER TABLE trip_trip_members ADD COLUMN ready_to_settle INT DEFAULT 0');
$pdo->exec('ALTER TABLE trip_trip_members ADD COLUMN ready_to_settle_at TIMESTAMP');
$pdo->exec('ALTER TABLE trip_expenses ADD COLUMN amount DECIMAL(10,2)');
$pdo->exec('ALTER TABLE trip_expense_participants ADD COLUMN owed_cents INT');
$pdo->exec('DROP TABLE trip_settlements');
$pdo->exec('CREATE TABLE trip_settlements (id INTEGER PRIMARY KEY AUTOINCREMENT,
 trip_id INT, from_user_id INT, to_user_id INT, amount_cents INT, status VARCHAR(20),
 created_at TIMESTAMP, marked_sent_by INT, marked_sent_at TIMESTAMP,
 confirmed_by INT, confirmed_at TIMESTAMP)');
$pdo->exec('INSERT INTO trip_trips(id,name,created_by,trip_mode,currency_code,status) VALUES (5,"Settling",1,"group","EUR","settling")');
$pdo->exec('INSERT INTO trip_trip_members(trip_id,user_id,role) VALUES (5,1,"owner"),(5,2,"member")');
$pdo->exec('INSERT INTO trip_settlements(id,trip_id,from_user_id,to_user_id,amount_cents,status) VALUES (7,5,2,1,1500,"pending")');
$_SERVER['HTTP_X_TRIP_ID'] = '5';

$count = static fn(int $user): int => (int) $pdo->query('SELECT COUNT(*) FROM trip_notifications WHERE user_id=' . $user)->fetchColumn();

invitation_expect(invitation_call('mark_settlement_sent_action', 2, ['settlement_id'=>7])['status'] === 200, 'Payer marks sent');
invitation_expect($count(1) === 1, 'Receiver notified once');
for ($i = 0; $i < 5; $i++) {
    invitation_expect(invitation_call('cancel_settlement_sent_action', 2, ['settlement_id'=>7])['status'] === 200, 'Payer cancels');
    invitation_expect(invitation_call('mark_settlement_sent_action', 2, ['settlement_id'=>7])['status'] === 200, 'Payer marks again');
}
invitation_expect($count(1) === 1, 'Toggling within 15 minutes notifies nobody again');
invitation_expect($pdo->query('SELECT status FROM trip_settlements WHERE id=7')->fetchColumn() === 'sent', 'Status still follows the last action');

invitation_expect(invitation_call('report_settlement_not_received_action', 1, ['settlement_id'=>7])['status'] === 200, 'Receiver reports not received');
invitation_expect($count(2) === 1, 'Payer notified once');
invitation_expect(invitation_call('mark_settlement_sent_action', 2, ['settlement_id'=>7])['status'] === 200, 'Payer marks sent again');
invitation_expect(invitation_call('report_settlement_not_received_action', 1, ['settlement_id'=>7])['status'] === 200, 'Receiver reports again');
invitation_expect($count(2) === 1, 'Payer not notified again within 15 minutes');

$old = gmdate('Y-m-d H:i:s', time() - 16 * 60);
$pdo->exec("UPDATE trip_notifications SET created_at='" . $old . "'");
invitation_expect(invitation_call('mark_settlement_sent_action', 2, ['settlement_id'=>7])['status'] === 200, 'Payer marks after the quiet period');
invitation_expect($count(1) === 2, 'Receiver notified again after 15 minutes');

invitation_expect(!$pdo->inTransaction(), 'No transaction leaked');
echo json_encode(['assertions'=>$assertions], JSON_THROW_ON_ERROR);
