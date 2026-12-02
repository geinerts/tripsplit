-- Push tokens are tied to the session that registered them, so a device whose session
-- ended (logout, expiry, session limit) stops receiving the account's pushes
-- (docs/api/session-revocation.md). NULL = registered before this change: account-wide
-- until the app registers again, which it does on every start.

SET @push_token_session_exists := (
  SELECT COUNT(1) FROM information_schema.columns
  WHERE table_schema = DATABASE() AND table_name = 'trip_user_push_tokens' AND column_name = 'session_id'
);
SET @push_token_session_sql := IF(@push_token_session_exists = 0,
  'ALTER TABLE trip_user_push_tokens ADD COLUMN session_id BIGINT UNSIGNED NULL DEFAULT NULL, ADD KEY idx_trip_user_push_tokens_session (session_id)',
  'SELECT 1');
PREPARE push_token_session_stmt FROM @push_token_session_sql;
EXECUTE push_token_session_stmt;
DEALLOCATE PREPARE push_token_session_stmt;
