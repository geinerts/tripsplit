<?php
declare(strict_types=1);

function app_events_column_available(PDO $pdo, string $columnName): bool
{
    static $cache = [];
    $column = strtolower(trim($columnName));
    if ($column === '' || !preg_match('/^[a-z0-9_]+$/', $column)) {
        return false;
    }
    if (array_key_exists($column, $cache)) {
        return $cache[$column];
    }

    try {
        $table = trim(table_name('app_events'), '`');
        if ($table === '' || !preg_match('/^[A-Za-z0-9_]+$/', $table)) {
            $cache[$column] = false;
            return false;
        }

        $stmt = $pdo->prepare(
            'SELECT COUNT(1)
             FROM information_schema.columns
             WHERE table_schema = DATABASE()
               AND table_name = :table_name
               AND column_name = :column_name'
        );
        $stmt->execute([
            'table_name' => $table,
            'column_name' => $column,
        ]);
        $cache[$column] = ((int) ($stmt->fetchColumn() ?: 0)) >= 1;
    } catch (Throwable) {
        $cache[$column] = false;
    }

    return $cache[$column];
}

function app_events_trip_activity_available(PDO $pdo): bool
{
    return app_events_column_available($pdo, 'trip_id')
        && app_events_column_available($pdo, 'payload_json');
}

/**
 * Member events keep the member's name in their payload for the trip activity
 * feed. When that member's account is erased the name is replaced, as the
 * privacy policy promises for names in shared trips.
 */
function app_events_scrub_user_names(PDO $pdo, int $userId): void
{
    if ($userId <= 0 || !app_events_trip_activity_available($pdo)) {
        return;
    }
    app_events_scrub_user_names_in_payloads($pdo, $userId);
}

/** @internal Rewrites the name keys; callers check the table first. */
function app_events_scrub_user_names_in_payloads(PDO $pdo, int $userId): void
{
    $table = table_name('app_events');
    foreach ([
        'trip.member_removed' => 'removed_user',
        'trip.member_left' => 'left_user',
        'trip.member_role_updated' => 'target_user',
    ] as $eventType => $key) {
        $pdo->prepare(
            'UPDATE ' . $table . '
             SET payload_json = JSON_SET(payload_json, \'$.' . $key . '_name\', \'Deleted User\')
             WHERE event_type = :event_type
               AND JSON_EXTRACT(payload_json, \'$.' . $key . '_id\') = CAST(:user_id AS UNSIGNED)
               AND JSON_EXTRACT(payload_json, \'$.' . $key . '_name\') IS NOT NULL'
        )->execute(['event_type' => $eventType, 'user_id' => $userId]);
    }
}

// Logs an app-level event: IDs and compact metadata. Member events also carry the
// member's name for the activity feed; app_events_scrub_user_names() removes it on erasure.
function app_event(
    PDO     $pdo,
    ?int    $userId,
    string  $eventType,
    ?string $entityType = null,
    ?int    $entityId   = null,
    ?int    $tripId     = null,
    array   $payload    = []
): void {
    try {
        $tbl = table_name('app_events');
        $columns = ['user_id', 'event_type', 'entity_type', 'entity_id'];
        $values = [$userId, $eventType, $entityType, $entityId];

        if ($tripId !== null && $tripId > 0 && app_events_column_available($pdo, 'trip_id')) {
            $columns[] = 'trip_id';
            $values[] = $tripId;
        }

        if ($payload !== [] && app_events_column_available($pdo, 'payload_json')) {
            $encodedPayload = json_encode($payload, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
            if (is_string($encodedPayload) && $encodedPayload !== '') {
                $columns[] = 'payload_json';
                $values[] = $encodedPayload;
            }
        }

        $columnSql = implode(', ', array_map(static fn(string $column): string => '`' . $column . '`', $columns));
        $placeholders = implode(', ', array_fill(0, count($columns), '?'));
        $pdo->prepare("
            INSERT INTO {$tbl} ({$columnSql})
            VALUES ({$placeholders})
        ")->execute($values);
    } catch (Throwable) {
        // Non-fatal — don't break the actual action if event log fails
    }
}
