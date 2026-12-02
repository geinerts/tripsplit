# Administrator 2FA

Implemented locally 2026-11-12. Closes F05 from the [2026-10-04 audit](audit-2026-10-04.md)
and makes 2FA mandatory for every admin account. Not deployed by this change.

## Policy

- Every admin account must use TOTP. A password-only session is never fully
  authenticated: all admin actions except enrolment answer
  `403 2fa_enrollment_required` (`api/lib/helpers/helper_admin_auth.php`, `admin_session_denial`).
- Login always creates an unverified session. The response says
  `requires_2fa` (enrolled) or `requires_2fa_enrollment` (not enrolled yet).
- A verified code is accepted once. `totp_last_counter` refuses a code (or an older
  one) that was already used, including the enrolment confirmation code.
- 2FA cannot be turned off in the panel. The `admin_panel_disable_totp` action is removed.

## Lifecycle (`api/lib/helpers/helper_admin_totp.php`)

| Step | Requirement | Effect |
| --- | --- | --- |
| Enrol (no 2FA yet) | Login session + password, within 24 h of account creation or 2FA reset (`totp_enroll_until`, since 2026-12-02) | New secret stored as **pending** only; outside the window `403 2fa_enrollment_closed` |
| Replace (2FA on) | Verified session + password + current code | New secret stored as pending; old one keeps working |
| Confirm | Code from the pending secret, within 10 minutes | Pending becomes active, every other session of this admin is deleted, this session is verified, audit `admin.totp.enable` / `admin.totp.replace` |
| Lost authenticator | Superadmin edits another admin ("Reset 2FA"), or operator CLI | 2FA removed, all sessions of that admin deleted, 24-hour enrolment window opened; next login must enrol |

A superadmin changing another admin's password or deactivating them also signs
that admin out everywhere. Setup and confirm are rate limited per IP and per admin.

Known limits: enrolment for an account that has no 2FA yet is protected by the
password only, so it is allowed only within 24 hours of account creation or a 2FA
reset (2026-12-02). Before, a guessed password for any admin who had not enrolled
was enough to enrol the attacker's authenticator and get a full session. An admin
who misses the window asks a superadmin, or the operator CLI, to reset 2FA. No email is sent when 2FA changes
(the audit log records it). Sessions are not rotated to a new cookie on verification.

## Encryption key rotation

Secrets are AES-256-GCM encrypted with `TRIP_ADMIN_TOTP_ENCRYPTION_KEY`. During
rotation `TRIP_ADMIN_TOTP_ENCRYPTION_KEY_PREVIOUS` holds the old key; it is only
used for reading. No admin has to re-enrol.

1. `sudo php scripts/admin_totp.php status`
2. Generate a key (`openssl rand -hex 48`). In the server env file set
   `TRIP_ADMIN_TOTP_ENCRYPTION_KEY_PREVIOUS` to the old value and
   `TRIP_ADMIN_TOTP_ENCRYPTION_KEY` to the new one. Reload PHP-FPM.
3. `sudo php scripts/admin_totp.php rotate-key` (dry run). If it reports an
   unreadable secret, stop: nothing was changed.
4. `sudo php scripts/admin_totp.php rotate-key --apply`
5. Remove `TRIP_ADMIN_TOTP_ENCRYPTION_KEY_PREVIOUS`, reload PHP-FPM, log in with 2FA.
6. Delete old env copies that contain the old key.

Recovery without the panel: `sudo php scripts/admin_totp.php reset --username=NAME --apply`.

## Login and 2FA limits (2026-11-19)

- 2FA attempts are limited per admin account across all sessions: 10 per
  15-minute window and 30 per UTC day per account and network (IPv6 /64), and 100
  per UTC day per account from all networks (`ADMIN_2FA_ACCOUNT_MAX_*`), on top of
  the per-IP and per-session limits. A new password login no longer resets them.
  Before 2026-12-02 the 30-per-day limit was per account only, so anyone holding the
  password could lock the real admin out of 2FA until UTC midnight.
- A failed password login updates `failed_login_count` and writes the audit entry
  after the response (2026-12-02), so response time does not show real usernames.
- There is no account-wide password lock any more: it let anyone lock a real
  admin out. Password attempts are limited per IP and per account-and-IP, where
  the account is the resolved admin row, so case variants share one counter.
  `failed_login_count` is still counted (atomically) for the audit trail.
- Unknown and inactive usernames are checked against a cost-12 dummy hash, and
  older admin hashes are upgraded to cost 12 on login, so timing does not reveal
  usernames. Locked, unknown and wrong-password answers are the same 401.
- Tests: `api/tests/Unit/AdminLoginSecurityTest.php`.

## Rollout

1. Back up the database.
2. Apply `sql/migrations/2026-11-12-admin-totp-lifecycle.sql` **before** the code
   (the new code reads the new columns; without them admin login 2FA fails).
3. Deploy the backend and `admin2/` (asset versions bumped to `app.css?v=14`, `app.js?v=17`).
4. Log in at the admin host. Without 2FA the panel asks you to enrol at once.
5. Rotate the key as above.

## Verification

- `api/tests/Unit/AdminTotpLifecycleTest.php`: 11 tests on SQLite for enrolment,
  replacement, expiry, replay, reset, key rotation and the removed disable route.
  Row locking (`FOR UPDATE`) is not exercised on SQLite.
- `admin2/tests/admin-mfa.test.cjs`: mocked-API browser test of enrolment and
  replacement at 1280 px and 390 px.
