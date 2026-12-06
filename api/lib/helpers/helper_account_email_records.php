<?php
declare(strict_types=1);

// Account email records (app events email.sent / email.failed, see send_account_email)
// are kept 30 days and removed when the account is erased, as the privacy policy says.

/** Days an account email record is kept, like the trip report queue. */
const ACCOUNT_EMAIL_RETENTION_DAYS = 30;

/** Whether account email records can be read and removed (the app events table exists). */
function account_email_records_available(PDO $pdo): bool
{
    return function_exists('app_events_column_available') && app_events_column_available($pdo, 'event_type');
}

/**
 * Removes account email records older than ACCOUNT_EMAIL_RETENTION_DAYS, at most
 * $limit per call. A dry run only counts them. Returns how many were (or would be) removed.
 */
function purge_old_account_emails(PDO $pdo, int $now, bool $dryRun = false, int $limit = 5000): int
{
    if (!account_email_records_available($pdo)) {
        return 0;
    }
    $limit = max(1, min(50_000, $limit));
    $table = table_name('app_events');
    $where = "event_type IN ('email.sent', 'email.failed') AND created_at < :cutoff";
    $cutoff = ['cutoff' => gmdate('Y-m-d H:i:s', $now - ACCOUNT_EMAIL_RETENTION_DAYS * 86_400)];
    if ($dryRun) {
        $stmt = $pdo->prepare("SELECT COUNT(*) FROM (SELECT 1 FROM {$table} WHERE {$where} LIMIT {$limit}) old_emails");
        $stmt->execute($cutoff);
        return (int) $stmt->fetchColumn();
    }
    $stmt = $pdo->prepare("DELETE FROM {$table} WHERE {$where} LIMIT {$limit}");
    $stmt->execute($cutoff);
    return $stmt->rowCount();
}

/** Removes every account email record of a user, when the account is erased. */
function delete_account_emails(PDO $pdo, int $userId): void
{
    if ($userId <= 0 || !account_email_records_available($pdo)) {
        return;
    }
    $pdo->prepare('DELETE FROM ' . table_name('app_events')
        . " WHERE user_id = :id AND event_type IN ('email.sent', 'email.failed')")->execute(['id' => $userId]);
}
