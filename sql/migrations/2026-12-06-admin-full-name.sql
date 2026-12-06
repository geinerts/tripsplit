-- Admin accounts get a full name (owner request 2026-12-06). New admins must
-- give one; existing rows stay NULL until a superadmin adds it in Edit.
-- Apply before deploying the backend that reads this column.
ALTER TABLE trip_admin_users
  ADD COLUMN full_name VARCHAR(100) NULL DEFAULT NULL AFTER username;
