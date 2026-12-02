CREATE TABLE IF NOT EXISTS trip_users (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  first_name VARCHAR(64) NULL,
  last_name VARCHAR(64) NULL,
  nickname VARCHAR(32) NOT NULL,
  email VARCHAR(255) NULL,
  password_hash VARCHAR(255) NULL,
  has_password TINYINT(1) NULL DEFAULT NULL,
  credentials_required TINYINT(1) NOT NULL DEFAULT 1,
  account_status ENUM('active', 'deactivated', 'deleted') NOT NULL DEFAULT 'active',
  email_verification_can_reactivate TINYINT(1) NOT NULL DEFAULT 0,
  email_verified_at TIMESTAMP NULL DEFAULT NULL,
  deactivated_at TIMESTAMP NULL DEFAULT NULL,
  deleted_at TIMESTAMP NULL DEFAULT NULL,
  device_token CHAR(64) NOT NULL,
  avatar_path VARCHAR(255) NULL,
  bank_country_code CHAR(2) NULL,
  bank_account_holder VARCHAR(120) NULL,
  bank_account_number VARCHAR(64) NULL,
  bank_iban VARCHAR(34) NULL,
  bank_bic VARCHAR(11) NULL,
  bank_sort_code VARCHAR(16) NULL,
  bank_routing_number VARCHAR(16) NULL,
  revolut_handle VARCHAR(80) NULL,
  revolut_me_link VARCHAR(255) NULL,
  paypal_me_link VARCHAR(255) NULL,
  wise_pay_link VARCHAR(255) NULL,
  share_payment_details_with_trips TINYINT(1) NOT NULL DEFAULT 0,
  preferred_currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
  locale VARCHAR(8) CHARACTER SET ascii COLLATE ascii_general_ci NULL DEFAULT NULL,
  guest_trip_id INT UNSIGNED NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_users_account_status (account_status, created_at, id),
  KEY idx_trip_users_guest_trip (guest_trip_id),
  UNIQUE KEY uq_trip_users_device_token (device_token),
  UNIQUE KEY uq_trip_users_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_user_identities (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  provider ENUM('google', 'apple') NOT NULL,
  provider_subject VARCHAR(191) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  email VARCHAR(255) NULL,
  email_verified TINYINT(1) NOT NULL DEFAULT 0,
  payload_json JSON NULL,
  provider_token_enc TEXT NULL,
  last_login_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_user_identities_provider_subject (provider, provider_subject),
  UNIQUE KEY uq_trip_user_identities_user_provider (user_id, provider),
  KEY idx_trip_user_identities_user (user_id, updated_at, id),
  KEY idx_trip_user_identities_email (email, provider),
  CONSTRAINT fk_trip_user_identities_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



CREATE TABLE IF NOT EXISTS trip_trips (
  destinations_json TEXT NULL,
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL,
  trip_mode ENUM('group', 'solo') NOT NULL DEFAULT 'group',
  currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
  budget_cents BIGINT UNSIGNED NULL DEFAULT NULL,
  status ENUM('active', 'settling', 'archived') NOT NULL DEFAULT 'active',
  created_by INT UNSIGNED NULL,
  date_from DATE NULL DEFAULT NULL,
  date_to DATE NULL DEFAULT NULL,
  image_path VARCHAR(255) NULL,
  ended_at TIMESTAMP NULL DEFAULT NULL,
  archived_at TIMESTAMP NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_trips_status (status, created_at, id),
  KEY idx_trip_trips_created_at (created_at, id),
  KEY idx_trip_trips_created_by (created_by),
  CONSTRAINT fk_trip_trips_created_by FOREIGN KEY (created_by) REFERENCES trip_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_travel_places (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  trip_id INT UNSIGNED NULL,
  source_key VARCHAR(40) NOT NULL DEFAULT 'manual',
  trip_name VARCHAR(120) NULL,
  title VARCHAR(120) NOT NULL DEFAULT '',
  photo_data MEDIUMBLOB NULL,
  photo_source VARCHAR(10) NULL,
  photo_version INT UNSIGNED NOT NULL DEFAULT 0,
  place_key CHAR(64) NOT NULL,
  city VARCHAR(120) NOT NULL,
  region VARCHAR(120) NOT NULL DEFAULT '',
  country VARCHAR(120) NOT NULL,
  country_code CHAR(2) NOT NULL,
  latitude DECIMAL(8,5) NOT NULL,
  longitude DECIMAL(9,5) NOT NULL,
  visited_on DATE NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uniq_travel_visit (user_id, place_key, visited_on, source_key),
  KEY idx_travel_places_user_date (user_id, visited_on),
  CONSTRAINT fk_travel_places_trip FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE SET NULL,
  CONSTRAINT fk_travel_places_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_friends (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_a_id INT UNSIGNED NOT NULL,
  user_b_id INT UNSIGNED NOT NULL,
  requested_by INT UNSIGNED NOT NULL,
  status ENUM('pending','accepted','rejected') NOT NULL DEFAULT 'pending',
  responded_at TIMESTAMP NULL DEFAULT NULL,
  closed_by INT UNSIGNED NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_friends_pair (user_a_id, user_b_id),
  KEY idx_trip_friends_a_status (user_a_id, status, updated_at),
  KEY idx_trip_friends_b_status (user_b_id, status, updated_at),
  KEY idx_trip_friends_requested_by (requested_by, status, updated_at),
  CONSTRAINT fk_trip_friends_user_a FOREIGN KEY (user_a_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_friends_user_b FOREIGN KEY (user_b_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_friends_requested_by FOREIGN KEY (requested_by) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_friend_link_resolutions (
  actor_user_id INT UNSIGNED NOT NULL,
  target_user_id INT UNSIGNED NOT NULL,
  resolved_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (actor_user_id, target_user_id),
  KEY idx_trip_friend_link_resolutions_resolved (resolved_at),
  CONSTRAINT fk_trip_friend_link_resolutions_actor FOREIGN KEY (actor_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_friend_link_resolutions_target FOREIGN KEY (target_user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_friend_link_tokens (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  token_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  expires_at TIMESTAMP NOT NULL,
  revoked_at TIMESTAMP NULL DEFAULT NULL,
  last_used_at TIMESTAMP NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_friend_link_tokens_hash (token_hash),
  KEY idx_trip_friend_link_tokens_user_active (user_id, revoked_at, expires_at, id),
  KEY idx_trip_friend_link_tokens_expires (expires_at),
  CONSTRAINT fk_trip_friend_link_tokens_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_trip_members (
  trip_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ready_to_settle TINYINT(1) NOT NULL DEFAULT 0,
  ready_to_settle_at TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (trip_id, user_id),
  KEY idx_trip_trip_members_user (user_id),
  CONSTRAINT fk_trip_trip_members_trip FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_trip_members_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_live_locations (
  trip_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  session_token CHAR(64) NOT NULL,
  expires_at DATETIME NOT NULL,
  latitude DOUBLE NULL,
  longitude DOUBLE NULL,
  accuracy_m DOUBLE NULL,
  observed_at DATETIME NULL,
  updated_at DATETIME NULL,
  PRIMARY KEY (trip_id, user_id),
  KEY idx_live_expiry (expires_at),
  KEY idx_live_user (user_id),
  CONSTRAINT fk_live_member FOREIGN KEY (trip_id, user_id)
    REFERENCES trip_trip_members(trip_id, user_id) ON DELETE CASCADE,
  CONSTRAINT fk_live_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_live_trip FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_expenses (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
  source_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  fx_rate_to_trip DECIMAL(18,8) NOT NULL DEFAULT 1.00000000,
  category VARCHAR(64) NOT NULL DEFAULT 'other',
  note VARCHAR(255) NOT NULL DEFAULT '',
  split_mode ENUM('equal', 'exact', 'percent', 'shares', 'adjustment', 'itemized') NOT NULL DEFAULT 'equal',
  paid_by INT UNSIGNED NOT NULL,
  expense_date DATE NOT NULL,
  receipt_path VARCHAR(255) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_expenses_trip_id (trip_id),
  KEY idx_trip_expenses_date (expense_date, id),
  KEY idx_trip_expenses_paid_by (paid_by),
  CONSTRAINT fk_trip_expenses_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_expenses_paid_by FOREIGN KEY (paid_by) REFERENCES trip_users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_expense_participants (
  expense_id BIGINT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  owed_cents BIGINT UNSIGNED NOT NULL DEFAULT 0,
  split_value BIGINT NOT NULL DEFAULT 0,
  PRIMARY KEY (expense_id, user_id),
  KEY idx_trip_expense_participants_user (user_id),
  CONSTRAINT fk_trip_expense_participants_expense FOREIGN KEY (expense_id) REFERENCES trip_expenses(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_expense_participants_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_expense_items (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  expense_id BIGINT UNSIGNED NOT NULL,
  position SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  name VARCHAR(80) NOT NULL DEFAULT '',
  amount_cents BIGINT UNSIGNED NOT NULL,
  is_extra TINYINT(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY idx_trip_expense_items_expense (expense_id, position),
  CONSTRAINT fk_trip_expense_items_expense FOREIGN KEY (expense_id) REFERENCES trip_expenses(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_expense_item_participants (
  item_id BIGINT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (item_id, user_id),
  KEY idx_trip_expense_item_participants_user (user_id),
  CONSTRAINT fk_trip_expense_item_participants_item FOREIGN KEY (item_id) REFERENCES trip_expense_items(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_expense_item_participants_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_quick_splits (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  created_by INT UNSIGNED NOT NULL,
  amount_cents BIGINT UNSIGNED NOT NULL,
  currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
  category VARCHAR(64) NOT NULL DEFAULT 'other',
  subcategory VARCHAR(40) NULL DEFAULT NULL,
  note VARCHAR(255) NOT NULL DEFAULT '',
  split_mode ENUM('equal', 'exact', 'percent', 'shares', 'adjustment', 'itemized') NOT NULL DEFAULT 'equal',
  split_date DATE NOT NULL,
  receipt_path VARCHAR(255) NULL DEFAULT NULL,
  client_mutation_id VARCHAR(96) CHARACTER SET ascii COLLATE ascii_general_ci NULL DEFAULT NULL,
  moved_trip_id INT UNSIGNED NULL DEFAULT NULL,
  moved_expense_id BIGINT UNSIGNED NULL DEFAULT NULL,
  moved_at TIMESTAMP NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_quick_splits_mutation (created_by, client_mutation_id),
  KEY idx_trip_quick_splits_creator (created_by, moved_at, split_date, id),
  CONSTRAINT fk_trip_quick_splits_creator FOREIGN KEY (created_by) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_quick_splits_moved_trip FOREIGN KEY (moved_trip_id) REFERENCES trip_trips(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- user_id is set for Splyto accounts; name is saved for everyone and shown when the account is gone.
CREATE TABLE IF NOT EXISTS trip_quick_split_people (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  quick_split_id BIGINT UNSIGNED NOT NULL,
  position SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  user_id INT UNSIGNED NULL DEFAULT NULL,
  name VARCHAR(32) NOT NULL DEFAULT '',
  is_payer TINYINT(1) NOT NULL DEFAULT 0,
  owed_cents BIGINT UNSIGNED NOT NULL DEFAULT 0,
  split_value BIGINT NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY idx_trip_quick_split_people_split (quick_split_id, position),
  KEY idx_trip_quick_split_people_user (user_id, quick_split_id),
  CONSTRAINT fk_trip_quick_split_people_split FOREIGN KEY (quick_split_id) REFERENCES trip_quick_splits(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_quick_split_people_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_quick_split_items (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  quick_split_id BIGINT UNSIGNED NOT NULL,
  position SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  name VARCHAR(80) NOT NULL DEFAULT '',
  amount_cents BIGINT UNSIGNED NOT NULL,
  is_extra TINYINT(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY idx_trip_quick_split_items_split (quick_split_id, position),
  CONSTRAINT fk_trip_quick_split_items_split FOREIGN KEY (quick_split_id) REFERENCES trip_quick_splits(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_quick_split_item_people (
  item_id BIGINT UNSIGNED NOT NULL,
  person_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (item_id, person_id),
  KEY idx_trip_quick_split_item_people_person (person_id),
  CONSTRAINT fk_trip_quick_split_item_people_item FOREIGN KEY (item_id) REFERENCES trip_quick_split_items(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_quick_split_item_people_person FOREIGN KEY (person_id) REFERENCES trip_quick_split_people(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_quick_split_shares (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  quick_split_id BIGINT UNSIGNED NOT NULL,
  token_salt CHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  token_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  show_receipt TINYINT(1) NOT NULL DEFAULT 0,
  created_by INT UNSIGNED NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP NOT NULL,
  revoked_at TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_quick_split_shares_token (token_hash),
  KEY idx_trip_quick_split_shares_split (quick_split_id, revoked_at, expires_at),
  CONSTRAINT fk_trip_quick_split_shares_split FOREIGN KEY (quick_split_id) REFERENCES trip_quick_splits(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_quick_split_shares_creator FOREIGN KEY (created_by) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_settlements (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NOT NULL,
  from_user_id INT UNSIGNED NOT NULL,
  to_user_id INT UNSIGNED NOT NULL,
  amount_cents BIGINT UNSIGNED NOT NULL,
  status ENUM('pending', 'sent', 'confirmed') NOT NULL DEFAULT 'pending',
  marked_sent_by INT UNSIGNED NULL,
  marked_sent_at TIMESTAMP NULL DEFAULT NULL,
  confirmed_by INT UNSIGNED NULL,
  confirmed_at TIMESTAMP NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_settlements_trip_pair (trip_id, from_user_id, to_user_id),
  KEY idx_trip_settlements_trip_status (trip_id, status, id),
  KEY idx_trip_settlements_from_user (from_user_id),
  KEY idx_trip_settlements_to_user (to_user_id),
  CONSTRAINT fk_trip_settlements_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_settlements_from_user FOREIGN KEY (from_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_settlements_to_user FOREIGN KEY (to_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_settlements_marked_sent_by FOREIGN KEY (marked_sent_by) REFERENCES trip_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_trip_settlements_confirmed_by FOREIGN KEY (confirmed_by) REFERENCES trip_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_payments (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NOT NULL,
  from_user_id INT UNSIGNED NOT NULL,
  to_user_id INT UNSIGNED NOT NULL,
  amount_cents BIGINT UNSIGNED NOT NULL,
  status ENUM('requested', 'sent', 'confirmed', 'cancelled') NOT NULL DEFAULT 'sent',
  note VARCHAR(255) NULL,
  requester_user_id INT UNSIGNED NULL,
  share_payment_details TINYINT(1) NOT NULL DEFAULT 0,
  requested_at TIMESTAMP NULL DEFAULT NULL,
  marked_sent_by INT UNSIGNED NULL,
  marked_sent_at TIMESTAMP NULL DEFAULT NULL,
  confirmed_by INT UNSIGNED NULL,
  confirmed_at TIMESTAMP NULL DEFAULT NULL,
  cancelled_by INT UNSIGNED NULL,
  cancelled_at TIMESTAMP NULL DEFAULT NULL,
  cancel_reason ENUM('sender_cancelled', 'not_received', 'request_cancelled', 'request_declined') NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_payments_trip_status (trip_id, status, id),
  KEY idx_trip_payments_trip_pair_status (trip_id, from_user_id, to_user_id, status),
  KEY idx_trip_payments_from_user (from_user_id),
  KEY idx_trip_payments_to_user (to_user_id),
  KEY idx_trip_payments_requester (requester_user_id),
  CONSTRAINT fk_trip_payments_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_payments_from_user FOREIGN KEY (from_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_payments_to_user FOREIGN KEY (to_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_payments_requester_user_id FOREIGN KEY (requester_user_id) REFERENCES trip_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_trip_payments_marked_sent_by FOREIGN KEY (marked_sent_by) REFERENCES trip_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_trip_payments_confirmed_by FOREIGN KEY (confirmed_by) REFERENCES trip_users(id) ON DELETE SET NULL,
  CONSTRAINT fk_trip_payments_cancelled_by FOREIGN KEY (cancelled_by) REFERENCES trip_users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_notifications (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NULL,
  user_id INT UNSIGNED NOT NULL,
  type VARCHAR(48) NOT NULL,
  title VARCHAR(120) NOT NULL,
  body VARCHAR(255) NOT NULL,
  payload_json JSON NULL,
  is_read TINYINT(1) NOT NULL DEFAULT 0,
  read_at TIMESTAMP NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_notifications_user_trip (user_id, trip_id, is_read, id),
  KEY idx_trip_notifications_trip (trip_id, id),
  CONSTRAINT fk_trip_notifications_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_notifications_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_user_push_tokens (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  provider ENUM('apns', 'fcm') NOT NULL,
  platform ENUM('ios', 'android', 'web') NOT NULL,
  push_token VARCHAR(512) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  device_uid VARCHAR(128) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
  app_bundle VARCHAR(191) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
  session_id BIGINT UNSIGNED NULL DEFAULT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  last_seen_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_user_push_tokens_token (push_token),
  KEY idx_trip_user_push_tokens_user_active (user_id, is_active, last_seen_at, id),
  KEY idx_trip_user_push_tokens_device (device_uid, user_id),
  KEY idx_trip_user_push_tokens_session (session_id),
  CONSTRAINT fk_trip_user_push_tokens_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_push_queue (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  notification_id BIGINT UNSIGNED NULL,
  user_id INT UNSIGNED NOT NULL,
  trip_id INT UNSIGNED NULL,
  type VARCHAR(48) NOT NULL,
  title VARCHAR(120) NOT NULL,
  body VARCHAR(255) NOT NULL,
  payload_json JSON NULL,
  status ENUM('pending', 'processing', 'sent', 'failed') NOT NULL DEFAULT 'pending',
  attempts TINYINT UNSIGNED NOT NULL DEFAULT 0,
  last_error VARCHAR(1000) NULL,
  next_attempt_at DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  sent_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_push_queue_status_next (status, next_attempt_at, id),
  KEY idx_trip_push_queue_user_status (user_id, status, id),
  KEY idx_trip_push_queue_created (created_at, id),
  CONSTRAINT fk_trip_push_queue_notification_id FOREIGN KEY (notification_id) REFERENCES trip_notifications(id) ON DELETE SET NULL,
  CONSTRAINT fk_trip_push_queue_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_push_queue_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_user_notification_preferences (
  user_id INT UNSIGNED NOT NULL,
  in_app_banner_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_expense_added_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_friend_invites_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_friend_invite_received_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_friend_invite_accepted_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_trip_updates_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_trip_added_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_trip_member_added_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_trip_finished_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_member_ready_to_settle_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_trip_ready_to_settle_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_settlement_updates_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_settlement_reminder_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_settlement_auto_reminder_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_settlement_sent_enabled TINYINT(1) NOT NULL DEFAULT 1,
  in_app_settlement_confirmed_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_expense_added_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_friend_invites_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_trip_updates_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_settlement_updates_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_comments_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_trip_invites_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_trip_status_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_payment_requests_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_payments_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_reminders_enabled TINYINT(1) NOT NULL DEFAULT 1,
  push_location_enabled TINYINT(1) NOT NULL DEFAULT 1,
  email_trip_report_enabled TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id),
  CONSTRAINT fk_trip_user_notification_preferences_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_schema_migrations (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  migration_name VARCHAR(255) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  checksum_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  execution_ms INT UNSIGNED NOT NULL DEFAULT 0,
  executed_by VARCHAR(120) NULL,
  applied_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_schema_migrations_name (migration_name),
  KEY idx_trip_schema_migrations_applied_at (applied_at, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_settlement_reminder_state (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  settlement_id BIGINT UNSIGNED NOT NULL,
  trip_id INT UNSIGNED NOT NULL,
  settlement_status ENUM('pending', 'sent') NOT NULL,
  last_reminded_at DATETIME NOT NULL,
  reminder_count INT UNSIGNED NOT NULL DEFAULT 1,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_settlement_reminder_state (settlement_id, settlement_status),
  KEY idx_trip_settlement_reminder_trip (trip_id, last_reminded_at),
  CONSTRAINT fk_trip_settlement_reminder_settlement_id FOREIGN KEY (settlement_id) REFERENCES trip_settlements(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_settlement_reminder_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_feedback (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  trip_id INT UNSIGNED NULL,
  type ENUM('bug', 'suggestion') NOT NULL,
  status ENUM('open', 'archived') NOT NULL DEFAULT 'open',
  note TEXT NULL,
  screenshot_path VARCHAR(255) NULL,
  screenshot_size INT UNSIGNED NULL,
  app_platform VARCHAR(32) NULL,
  app_version VARCHAR(64) NULL,
  build_number VARCHAR(32) NULL,
  locale VARCHAR(24) NULL,
  context_json LONGTEXT NULL,
  archived_at TIMESTAMP NULL DEFAULT NULL,
  archived_comment VARCHAR(500) NULL,
  archived_by_admin VARCHAR(80) NULL,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_feedback_status_created (status, created_at, id),
  KEY idx_trip_feedback_user_created (user_id, created_at, id),
  KEY idx_trip_feedback_trip_created (trip_id, created_at, id),
  KEY idx_trip_feedback_type_created (type, created_at, id),
  CONSTRAINT fk_trip_feedback_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_feedback_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_feedback_status_history (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  feedback_id BIGINT UNSIGNED NOT NULL,
  action ENUM('created', 'archived', 'deleted') NOT NULL,
  from_status ENUM('open', 'archived') NULL,
  to_status ENUM('open', 'archived') NULL,
  comment VARCHAR(500) NULL,
  actor VARCHAR(80) NOT NULL DEFAULT 'system',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_feedback_status_history_feedback (feedback_id, id),
  KEY idx_trip_feedback_status_history_created (created_at, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_request_limits (
  scope VARCHAR(48) NOT NULL,
  subject_hash CHAR(64) NOT NULL,
  window_start INT UNSIGNED NOT NULL,
  hits INT UNSIGNED NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (scope, subject_hash, window_start),
  KEY idx_trip_request_limits_updated_at (updated_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_mutation_idempotency (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  trip_id INT UNSIGNED NOT NULL,
  action VARCHAR(64) NOT NULL,
  mutation_id VARCHAR(96) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  response_status SMALLINT UNSIGNED NOT NULL DEFAULT 200,
  response_json LONGTEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_mutation_idempotency_user_trip_action_mutation (
    user_id,
    trip_id,
    action,
    mutation_id
  ),
  KEY idx_trip_mutation_idempotency_created (created_at, id),
  CONSTRAINT fk_trip_mutation_idempotency_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_mutation_idempotency_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_upload_daily_usage (
  scope ENUM('user', 'trip') NOT NULL,
  scope_id INT UNSIGNED NOT NULL,
  day_utc DATE NOT NULL,
  files_count INT UNSIGNED NOT NULL DEFAULT 0,
  total_bytes BIGINT UNSIGNED NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (scope, scope_id, day_utc),
  KEY idx_trip_upload_daily_usage_day (day_utc, updated_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_refresh_tokens (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  token_hash CHAR(64) NOT NULL,
  expires_at DATETIME NOT NULL,
  revoked_at DATETIME NULL DEFAULT NULL,
  last_used_at DATETIME NULL DEFAULT NULL,
  user_agent VARCHAR(255) NULL,
  ip_address VARCHAR(45) NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_refresh_tokens_hash (token_hash),
  KEY idx_trip_refresh_tokens_user_active (user_id, revoked_at, expires_at),
  KEY idx_trip_refresh_tokens_expires (expires_at),
  CONSTRAINT fk_trip_refresh_tokens_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_password_resets (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  token_hash CHAR(64) NOT NULL,
  credential_state_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NULL,
  expires_at DATETIME NOT NULL,
  used_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_password_resets_token_hash (token_hash),
  KEY idx_trip_password_resets_user (user_id),
  KEY idx_trip_password_resets_expires (expires_at),
  CONSTRAINT fk_trip_password_resets_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_email_verification_tokens (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  email VARCHAR(255) NOT NULL,
  token_hash CHAR(64) NOT NULL,
  expires_at DATETIME NOT NULL,
  used_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_email_verification_tokens_hash (token_hash),
  KEY idx_trip_email_verification_tokens_user (user_id, used_at, expires_at),
  KEY idx_trip_email_verification_tokens_email (email, used_at, expires_at),
  KEY idx_trip_email_verification_tokens_expires (expires_at),
  CONSTRAINT fk_trip_email_verification_tokens_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_email_change_requests (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  old_email VARCHAR(255) NOT NULL,
  new_email VARCHAR(255) NOT NULL,
  verify_token_hash CHAR(64) NOT NULL,
  cancel_token_hash CHAR(64) NOT NULL,
  expires_at DATETIME NOT NULL,
  verified_at DATETIME NULL DEFAULT NULL,
  cancelled_at DATETIME NULL DEFAULT NULL,
  consumed_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_email_change_requests_verify_hash (verify_token_hash),
  UNIQUE KEY uq_trip_email_change_requests_cancel_hash (cancel_token_hash),
  KEY idx_trip_email_change_requests_user_state (user_id, consumed_at, expires_at, id),
  KEY idx_trip_email_change_requests_new_email_state (new_email, consumed_at, expires_at, id),
  KEY idx_trip_email_change_requests_expires (expires_at),
  CONSTRAINT fk_trip_email_change_requests_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_account_action_tokens (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  action ENUM('reactivate', 'delete', 'deactivate') NOT NULL,
  token_hash CHAR(64) NOT NULL,
  credential_state_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NULL,
  expires_at DATETIME NOT NULL,
  used_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_account_action_tokens_hash (token_hash),
  KEY idx_trip_account_action_tokens_user_action (user_id, action, used_at, expires_at),
  KEY idx_trip_account_action_tokens_expires (expires_at),
  CONSTRAINT fk_trip_account_action_tokens_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_trip_invites (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NOT NULL,
  created_by INT UNSIGNED NOT NULL,
  target_user_id INT UNSIGNED NULL,
  response ENUM('accepted', 'declined') NULL,
  invite_code CHAR(10) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  expires_at DATETIME NOT NULL,
  revoked_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_trip_invites_code (invite_code),
  KEY idx_trip_trip_invites_trip_active (trip_id, revoked_at, expires_at, id),
  KEY idx_trip_trip_invites_expires (expires_at),
  KEY idx_trip_invites_target (trip_id, target_user_id, revoked_at, expires_at),
  CONSTRAINT fk_trip_invites_target FOREIGN KEY (target_user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_trip_invites_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_trip_invites_created_by FOREIGN KEY (created_by) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_trip_invite_preview_tokens (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  trip_id INT UNSIGNED NOT NULL,
  invite_code CHAR(10) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  nonce_hash CHAR(64) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  expires_at DATETIME NOT NULL,
  used_at DATETIME NULL DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_trip_invite_preview_tokens_nonce_hash (nonce_hash),
  KEY idx_trip_trip_invite_preview_tokens_user_state (user_id, used_at, expires_at, id),
  KEY idx_trip_trip_invite_preview_tokens_trip_invite (trip_id, invite_code, used_at, expires_at, id),
  KEY idx_trip_trip_invite_preview_tokens_expires (expires_at),
  CONSTRAINT fk_trip_trip_invite_preview_tokens_user_id FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_trip_invite_preview_tokens_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_random_orders (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NOT NULL,
  created_by INT UNSIGNED NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_trip_random_orders_trip_id (trip_id),
  KEY idx_trip_random_orders_created_at (created_at, id),
  CONSTRAINT fk_trip_random_orders_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_random_orders_created_by FOREIGN KEY (created_by) REFERENCES trip_users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_random_order_members (
  order_id BIGINT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  position INT UNSIGNED NOT NULL,
  PRIMARY KEY (order_id, user_id),
  KEY idx_trip_random_order_members_position (order_id, position),
  CONSTRAINT fk_trip_random_order_members_order FOREIGN KEY (order_id) REFERENCES trip_random_orders(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_random_order_members_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_random_draw_state (
  trip_id INT UNSIGNED NOT NULL,
  members_csv VARCHAR(1024) NOT NULL,
  remaining_csv VARCHAR(1024) NOT NULL,
  cycle_no INT UNSIGNED NOT NULL DEFAULT 1,
  draw_no INT UNSIGNED NOT NULL DEFAULT 0,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (trip_id),
  CONSTRAINT fk_trip_random_draw_state_trip_id FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_report_deliveries (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  trip_id INT UNSIGNED NOT NULL,
  user_id INT UNSIGNED NOT NULL,
  status ENUM('pending', 'sent', 'skipped', 'failed') NOT NULL DEFAULT 'pending',
  attempts TINYINT UNSIGNED NOT NULL DEFAULT 0,
  next_attempt_at DATETIME NOT NULL,
  created_at DATETIME NOT NULL,
  finished_at DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_report_delivery (trip_id, user_id),
  KEY idx_trip_report_due (status, next_attempt_at),
  KEY idx_trip_report_user (user_id),
  KEY idx_trip_report_finished (finished_at),
  CONSTRAINT fk_trip_report_trip FOREIGN KEY (trip_id) REFERENCES trip_trips(id) ON DELETE CASCADE,
  CONSTRAINT fk_trip_report_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_fx_rate_cache (
  rate_date DATE NOT NULL,
  from_currency CHAR(3) NOT NULL,
  to_currency CHAR(3) NOT NULL,
  rate DECIMAL(24,10) NOT NULL,
  PRIMARY KEY (rate_date, from_currency, to_currency)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_fx_rate_recent (
  rate_date DATE NOT NULL,
  from_currency CHAR(3) NOT NULL,
  to_currency CHAR(3) NOT NULL,
  rate DECIMAL(24,10) NULL,
  fetched_at DATETIME NOT NULL,
  PRIMARY KEY (rate_date, from_currency, to_currency),
  KEY idx_trip_fx_rate_recent_fetched (fetched_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Feature flags (docs/api/feature-flags.md).

CREATE TABLE IF NOT EXISTS trip_feature_flags (
  flag_key VARCHAR(40) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  mode ENUM('off', 'allowlist', 'everyone') NOT NULL DEFAULT 'off',
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  updated_by_admin_id INT UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (flag_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_user_features (
  user_id INT UNSIGNED NOT NULL,
  flag_key VARCHAR(40) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by_admin_id INT UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (user_id, flag_key),
  KEY idx_trip_user_features_flag (flag_key),
  CONSTRAINT fk_trip_user_features_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO trip_feature_flags (flag_key, mode) VALUES ('receipt_ai', 'off');

-- AI receipt scans (docs/api/receipt-scan.md).
CREATE TABLE IF NOT EXISTS trip_ai_scans (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  request_id VARCHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  receipt_path VARCHAR(255) NOT NULL,
  image_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  status ENUM('reserved', 'sent', 'done', 'failed') NOT NULL DEFAULT 'reserved',
  model VARCHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  reserved_microusd INT UNSIGNED NOT NULL DEFAULT 0,
  cost_microusd INT UNSIGNED NULL DEFAULT NULL,
  input_tokens INT UNSIGNED NULL DEFAULT NULL,
  output_tokens INT UNSIGNED NULL DEFAULT NULL,
  duration_ms INT UNSIGNED NULL DEFAULT NULL,
  error_code VARCHAR(40) CHARACTER SET ascii COLLATE ascii_bin NULL DEFAULT NULL,
  result_json MEDIUMTEXT NULL,
  budget_hour CHAR(15) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  budget_day CHAR(12) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  budget_month CHAR(9) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  finished_at TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_trip_ai_scans_request (user_id, request_id),
  KEY idx_trip_ai_scans_user_created (user_id, created_at),
  KEY idx_trip_ai_scans_hash (user_id, image_sha256, created_at),
  KEY idx_trip_ai_scans_created (created_at),
  CONSTRAINT fk_trip_ai_scans_user FOREIGN KEY (user_id) REFERENCES trip_users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trip_ai_budget (
  period CHAR(15) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  spent_microusd BIGINT UNSIGNED NOT NULL DEFAULT 0,
  reserved_microusd BIGINT UNSIGNED NOT NULL DEFAULT 0,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (period)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
