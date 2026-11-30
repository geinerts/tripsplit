-- Friend invites by user id need a known path to the person (docs/api/friend-invites.md):
-- the sender opened that person's friend link or QR code in the last hour, they share a
-- trip, or the person already invited the sender.

CREATE TABLE IF NOT EXISTS trip_friend_link_resolutions (
  actor_user_id INT UNSIGNED NOT NULL,
  target_user_id INT UNSIGNED NOT NULL,
  resolved_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (actor_user_id, target_user_id),
  KEY idx_trip_friend_link_resolutions_resolved (resolved_at),
  CONSTRAINT fk_trip_friend_link_resolutions_actor FOREIGN KEY (actor_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_friend_link_resolutions_target FOREIGN KEY (target_user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Who closed a friend request (rejected, cancelled or removed it). A person who refused
-- or removed the sender is not invited again by that sender for 30 days.
ALTER TABLE trip_friends
  ADD COLUMN closed_by INT UNSIGNED NULL DEFAULT NULL;
