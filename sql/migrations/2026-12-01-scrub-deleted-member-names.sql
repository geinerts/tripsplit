-- Member events keep the member's name in payload_json for the trip activity feed.
-- Erasing an account now replaces that name with "Deleted User"
-- (app_events_scrub_user_names). This does the same for accounts erased before.
UPDATE trip_app_events e
  JOIN trip_users u
    ON u.id = CAST(JSON_UNQUOTE(JSON_EXTRACT(e.payload_json, '$.removed_user_id')) AS UNSIGNED)
   AND u.account_status = 'deleted'
   SET e.payload_json = JSON_SET(e.payload_json, '$.removed_user_name', 'Deleted User')
 WHERE e.event_type = 'trip.member_removed'
   AND JSON_EXTRACT(e.payload_json, '$.removed_user_name') IS NOT NULL;

UPDATE trip_app_events e
  JOIN trip_users u
    ON u.id = CAST(JSON_UNQUOTE(JSON_EXTRACT(e.payload_json, '$.left_user_id')) AS UNSIGNED)
   AND u.account_status = 'deleted'
   SET e.payload_json = JSON_SET(e.payload_json, '$.left_user_name', 'Deleted User')
 WHERE e.event_type = 'trip.member_left'
   AND JSON_EXTRACT(e.payload_json, '$.left_user_name') IS NOT NULL;

UPDATE trip_app_events e
  JOIN trip_users u
    ON u.id = CAST(JSON_UNQUOTE(JSON_EXTRACT(e.payload_json, '$.target_user_id')) AS UNSIGNED)
   AND u.account_status = 'deleted'
   SET e.payload_json = JSON_SET(e.payload_json, '$.target_user_name', 'Deleted User')
 WHERE e.event_type = 'trip.member_role_updated'
   AND JSON_EXTRACT(e.payload_json, '$.target_user_name') IS NOT NULL;
