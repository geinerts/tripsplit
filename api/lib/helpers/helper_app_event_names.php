<?php
declare(strict_types=1);

/**
 * Member events keep the member's name in their payload for the trip activity
 * feed. When that member's account is erased the name is replaced, as the
 * privacy policy promises for names in shared trips.
 */
function app_events_scrub_user_names(PDO $pdo, int $userId): void
{
    // The table check lives in helper_app_events.php, which bootstrap loads.
    if ($userId <= 0 || !function_exists('app_events_trip_activity_available')
        || !app_events_trip_activity_available($pdo)) {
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
