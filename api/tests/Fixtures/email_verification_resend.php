<?php
declare(strict_types=1);
// Public verification resends are limited per account: 3 per rolling hour, 60 s apart
// (docs/api/registration-security.md). Real handler, synthetic tables and mailer.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/credentials_harness.php';
function app_event(PDO $pdo, mixed ...$args): void {}

$pdo = credentials_test_db();
reset_credentials_test_schema($pdo);
$pdo->exec('ALTER TABLE trip_users ADD COLUMN email_verification_can_reactivate TINYINT NOT NULL DEFAULT 0');
$pdo->exec('ALTER TABLE trip_users ADD COLUMN deactivated_at DATETIME NULL');
$pdo->exec('ALTER TABLE trip_users ADD COLUMN created_at DATETIME');
seed_credential_user($pdo, 'unverified');
$pdo->exec("UPDATE trip_users SET created_at = '" . gmdate('Y-m-d H:i:s') . "' WHERE id = 1");

$results = [];
$age = static function () use ($pdo): void {
    // Move every existing link two minutes into the past (past the 60 s gap).
    $rows = $pdo->query('SELECT id, created_at FROM trip_email_verification_tokens')->fetchAll();
    foreach ($rows as $row) {
        $pdo->prepare('UPDATE trip_email_verification_tokens SET created_at = ? WHERE id = ?')
            ->execute([gmdate('Y-m-d H:i:s', strtotime($row['created_at'] . ' UTC') - 120), $row['id']]);
    }
};
$send = static function (string $email) use (&$requestBody): array {
    $requestBody = ['email' => $email];
    return credential_test_response('request_email_verification_link_action');
};
$results[] = [$send('owner@example.invalid')['payload'], count($mail)];   // 1st: sent
$results[] = [$send('owner@example.invalid')['payload'], count($mail)];   // within 60 s: not sent
$age();
$results[] = [$send('owner@example.invalid')['payload'], count($mail)];   // 2nd
$age();
$results[] = [$send('owner@example.invalid')['payload'], count($mail)];   // 3rd
$age();
$results[] = [$send('owner@example.invalid')['payload'], count($mail)];   // 4th in the hour: not sent
$results[] = [$send('nobody@example.invalid')['payload'], count($mail)];  // unknown: same answer, no mail
echo json_encode(['results' => $results, 'open' => $pdo->inTransaction()], JSON_THROW_ON_ERROR);
