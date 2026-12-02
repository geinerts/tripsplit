-- First admin 2FA enrolment only within 24 hours of account creation or a 2FA
-- reset (2026-12-02 security scan, F5). Before, a guessed password for an admin
-- who had not enrolled yet was enough to enrol the attacker's authenticator.
-- NULL means the window is closed: existing admins without 2FA must be reset
-- (scripts/admin_totp.php reset --username=NAME --apply), which opens a new window.
-- Apply before deploying the backend that reads this column.
ALTER TABLE trip_admin_users
  ADD COLUMN totp_enroll_until DATETIME NULL DEFAULT NULL AFTER totp_last_counter;
