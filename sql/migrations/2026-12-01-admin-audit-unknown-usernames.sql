-- Failed admin logins with an unknown username used to store the typed text as the
-- actor name. That text is often a mistyped password, and ops admins can read the log.
-- New entries store 'unknown'; this clears the old ones the same way.
UPDATE trip_admin_audit_log
   SET admin_username = 'unknown'
 WHERE action = 'admin.auth.login_failed_unknown_user'
   AND admin_username <> 'unknown';
