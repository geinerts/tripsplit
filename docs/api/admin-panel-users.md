# Admin panel: users

Admin-only actions on `ops.splyto.eu`, used by `admin2/`. Not part of the mobile API.

## `admin_panel_user_search` and `admin_panel_user_detail`

Each user object has these fields in addition to `id`, `nickname`, `email`,
`account_status` and `created_at`:

| Field | Type | Meaning |
| --- | --- | --- |
| `sign_in_methods` | string[] | `email` when the user chose a password (`has_password = 1`), plus each linked provider (`apple`, `google`). Apple/Google sign-ups store a random placeholder hash, so for legacy rows with `has_password` NULL a stored hash counts as `email` only when no provider is linked. Empty for an account that cannot sign in (for example a deleted one). |
| `platforms` | string[] | Distinct push token platforms (`ios`, `android`, `web`), active or not. Empty when the app never registered for push. |
| `email_verified` | bool or null | Whether `email_verified_at` is set; `null` when the column is unavailable. |

The password hash is never selected; only a computed boolean is read.
With an empty `q`, the search lists the newest accounts first.

`admin_panel_user_search` also returns, per user:

| Field | Type | Meaning |
| --- | --- | --- |
| `trips_count` | int | Trips the user is a member of. |
| `last_active_at` | string or null | Latest `refresh_tokens.last_used_at`, including sessions revoked since; `null` when never used. |
| `premium_grant` | bool | An active admin Premium grant (not launch Premium). |

and `premium_for_everyone` (bool) for the whole response. Optional query parameters:
`sort` (`newest` default, `oldest`, `last_active`, `trips`), `platform` (`ios`, `android`),
`sign_in` (`email`, `apple`, `google`), `premium=1`, `unverified=1` (email set but not verified).
`sign_in=email` uses the same rule as the `email` entry in `sign_in_methods`, so the filter
and the badge always agree: a placeholder hash from an Apple/Google sign-up does not match.
`q` matches nickname or email; `%` and `_` are literal. Guests are never listed.

`admin_panel_user_detail` also returns `sessions` (active app sessions: `id`,
`created_at`, `last_used_at`, `user_agent` up to 120 characters; no token hashes or IPs),
`timeline` (the latest 25 app events: `event_type`, `entity_type`, `entity_id`,
`trip_id`, `trip_name`, `created_at`) and `members_count` for each trip.

`emails` (added 2026-12-06): up to 15 emails to the user, newest first, for support
cases such as "I did not get the email". Each row has `kind` (`verification`,
`password_reset`, `existing_account`, `account_deletion`, `trip_report`), `status`
(`sent` or `failed`; trip reports also `pending` or `skipped`) and `at`. A failed account
email has `reason`: `not_configured`, `network`, `bad_response` or `rejected` with
Resend's `http_status` and `error` name. A sent one has `provider_id`, Resend's message
id: `sent` means Resend accepted it, and delivery, bounces and spam reports are looked up
in Resend under that id. Trip reports add `trip_id`, `trip_name` and `attempts`. No
addresses, subjects or provider messages are returned or stored.

Account emails are recorded as app events `email.sent` and `email.failed` (entity
`email`, payload `kind` plus the codes above) from 2026-12-06 and kept 30 days, like the
trip report queue they are shown with: `scripts/run_email_verification_cleanup.php` removes
older ones (`purge_old_account_emails`), and erasing an account removes all of its records
(`delete_account_emails`). The privacy policy states both. These events are not user activity: the
Growth `active` count leaves them out, and the trip activity feed never shows them,
because they have no trip.

## `admin_panel_user_sign_out_everywhere`

POST `{user_id}`, support roles. Revokes every refresh session of the user
(`revoke_refresh_tokens_for_user`), which also ends their access tokens. The account
stays active. Audit `user.sessions.revoke_all` with the number of sessions. Returns `revoked`.

## `admin_panel_user_data_export` (added 2026-12-06)

POST `{user_id, reason}`, superadmin and admin only, at most 10 per admin in 15 minutes.
A copy of the user's personal data for an access or portability request (GDPR articles
15 and 20), built by `helper_user_data_export.php`. `reason` (1–300 characters) is
required. Every export is written to the audit log as `user.data_export` with the
reason; if that write fails, nothing is returned. Returns `export`; 404 for an unknown
user.

`export.export` holds `format` (`splyto-user-data-export`), `version` (2 since 2026-12-06; 1 had `sessions`, 0/1 flags and `destinations_json` text),
`generated_at`, `user_id`, `unavailable_sections` (sections that could not be read; the
rest is still returned), `truncated_sections` (notifications and activity keep the
newest 5000 rows) and `notes`. The sections: `account`, `payment_details`,
`sign_in_methods` (provider, email, last sign-in), `sign_in_tokens` (one row per
refresh token: the app swaps its token regularly, so one device leaves many rows; times,
user agent, IP address), `devices` (platform, app, locale), `notification_settings`, `friends`, `trips` (`destinations` as a list),
`expenses` (paid by the user or shared with them, with their share), `expense_comments`,
`reactions`, `settlements`, `payment_requests`, `trip_invitations`, `quick_splits` (with
people, items and share links), `travel_map`, `live_location`, `receipt_readings`,
`premium`, `features`, `feedback`, `email_changes`, `notifications`, `emails_sent`,
`trip_reports`, `activity` (event types only) and `files` (profile photo, covers of the
user's trips, receipts of expenses they paid and of their quick splits, visit photos,
feedback screenshots: listed by path, not included).

Yes/no fields (`is_*`, `has_*`, `*_enabled`, `*_by_me`, `email_verified`, `show_receipt`,
`share_payment_details_with_trips`) are `true` or `false`; `null` means not known, as with
`has_password` on accounts created before it was recorded. Times are UTC.

Never included: password and token hashes, push tokens, device and provider identifiers,
encrypted provider tokens, event payloads, receipt reading results, or other people's
details beyond the names shown next to the user's own records. The panel saves the
result as `splyto-user-<id>-<date>.json`; send it only to the account's own address.

## Dashboard, System and Security

- `admin_panel_dashboard` adds `stats.growth`: 30 daily rows (`date`, `signups`
  excluding guests, `active` = distinct users with an app event other than `email.*`, `trips`).
  `stats.push_failures_7d` (`failed`, `dead`, `days`) counts pushes whose status became
  failed or dead in the last 7 days; the Today card uses it, so old failures do not keep
  it amber. `stats.push_queue` still holds all-time counts per status.
- `admin_panel_system_health` (superadmin, admin, ops): `jobs` from heartbeat files,
  `system` (disk, database size, PHP/MySQL versions, deployed commit) and `push`
  (pending, oldest pending, failed in 24 h, last sent). See
  [job heartbeats](../../scripts/README.md#job-heartbeats).
  `server_errors` (added 2026-12-06) summarizes the PHP error log of the last 24 hours,
  because the server does not report to Sentry: `available`, `window_hours`, `total`,
  `counts` (`fatal`, `warning`, `notice` for notices and deprecations, `other` for lines
  the app writes with `error_log()`), up to 5 `top` groups (`level`, `message`, `count`,
  `last_at`; messages differing only in numbers are one group) and `complete` (false when
  only the last 1 MB was read and it starts inside the window). The log is rotated daily
  (`ops/logrotate/splyto-php`); when the window begins before the current file does, the
  end of the previous file (`.1`) is read too. Messages are cut to 200
  characters, and email addresses, IPv4 addresses and token-like strings are replaced with
  `[email]`, `[ip]` and `[token]`. The log is `TRIP_PHP_ERROR_LOG` when set, otherwise
  PHP's `error_log` setting (production: `/var/log/splyto-php/error.log`, set up by
  `scripts/apply_php_error_log.sh`); `{"available": false}` when it is missing or unreadable.
  Today counts fatal, warning and other entries; notices are shown but not counted.
- `admin_panel_sentry_summary` (superadmin, admin, ops, added 2026-12-05): a read-only
  summary of Sentry for the Today page. The server asks Sentry's organization issues API
  (`is:unresolved`, last 24 hours, newest first, 25 at most) on each call, with a 5-second
  timeout and at most 60 calls per admin in 15 minutes. It answers
  `{"configured": false}` without a token, `{"configured": true, "available": false,
  "error": "token_rejected" | "unavailable" | "settings_invalid"}` when Sentry can't be
  read, and otherwise `issues_24h` (Sentry's `X-Hits` when present), `new_24h` (first seen
  in the last 24 hours, counted in the fetched page; `new_complete` false when more issues
  exist), `link` (the issues page) and up to 5 `issues` with only `title`, `culprit`,
  `level`, `events`, `users`, `first_seen`, `last_seen` and `link`. Links are kept only
  for https `sentry.io` addresses. Titles can contain error text from the app.
  Settings in the server environment (never in the repository):
  `TRIP_SENTRY_API_TOKEN` (a token with only the `event:read` scope),
  `TRIP_SENTRY_ORG` (organization slug), optional `TRIP_SENTRY_PROJECT_ID` (numeric) and
  `TRIP_SENTRY_API_BASE` (default `https://sentry.io`; `https://de.sentry.io` for an EU
  organization). The token is sent only to an https `sentry.io` host and is never logged.
- Incidents were removed on 2026-12-05 (owner decision): `admin_panel_incidents`,
  `admin_panel_create_incident` and `admin_panel_update_incident` no longer exist, and
  `admin_panel_dashboard` no longer returns `open_incidents` or `recent_incidents`. The
  `trip_admin_incidents` table stays, and earlier `incident.*` audit entries stay in the log.
- `admin_panel_security_overview` (superadmin, admin): admin sign-in, 2FA and session
  events from the audit log for 7 days, `counts_7d`, `rate_limits_24h` per scope
  (peak hits in one window, requests, windows; subjects stay hashed) and the number
  of active admin sessions. Failed app (non-admin) logins are not recorded today.

## `admin_panel_user_delete`

Requires `reason`. Erases the account the same way as a confirmed self-service
deletion (`erase_account_for_deletion`): personal data, password, payment details,
avatar, friends, Apple/Google links (provider tokens are revoked), sessions and
push tokens are removed, and pending account links are consumed. Shared trip
history remains under "Deleted User". The audit entry keeps the nickname and
reason, not the email.

Errors: `400` missing `user_id` or `reason`, `404` unknown user, `409` already deleted.

## `admin_panel_setup_totp` and `admin_panel_confirm_totp` (enrolment window, 2026-12-02)

First enrolment (an admin without 2FA) is allowed only within 24 hours after the
admin account is created or its 2FA is reset (by a superadmin, "Reset 2FA", or by
`scripts/admin_totp.php reset`). The window is stored in `trip_admin_users.totp_enroll_until`.
Outside the window both actions answer:

```
403 {"ok": false, "code": "2fa_enrollment_closed",
     "error": "The time to set up two-factor authentication has passed. Ask a superadmin to reset 2FA for your account."}
```

This is checked before the password, so a closed window tells nothing about the password.
Replacing an existing authenticator is unchanged and has no window. Login and
`admin_panel_session_check` are unchanged (`requires_2fa_enrollment` stays true), so the
panel still shows the enrolment card and displays the error from the server.

Rollout: apply `sql/migrations/2026-12-02-admin-totp-enroll-window.sql` **before** deploying
the backend. The 2FA login check reads the new column, so deploying the code first
breaks admin login. Existing admins start with the window closed (NULL). An existing
admin who has not enrolled yet needs `scripts/admin_totp.php reset --username=NAME --apply`
(or a superadmin's "Reset 2FA"), which opens a new 24-hour window.

## Admin accounts (superadmin)

Changed 2026-12-06 (owner request): admin accounts have a full name, and passwords
follow one rule set (`api/lib/helpers/helper_admin_password.php`; the form in
`admin2/js/views/admin.js` shows the same rules live).

- `admin_panel_admin_users` returns `full_name` (string or `null` for accounts made
  before 2026-12-06) with each admin.
- `admin_panel_create_admin_user` POST `{full_name, username, email, password, role}`.
  All are required. `full_name` 2–100 characters without control characters;
  `username` is lower-cased, then must be 3–64 of `a-z 0-9 . _ -`; `email` must be a
  valid address. The audit entry `admin_user.create` records `username`, `full_name`
  and `role`.
- `admin_panel_update_admin_user` also accepts `full_name` (same rule) and, since
  2026-12-06, `email` (valid address, at most 255 bytes; `409` "Another admin already
  uses this email." when taken). Both are logged in `admin_user.update`; an email change
  also records `previous_email`. Changing the email does not sign the admin out: admins
  sign in with the username, and nothing is sent to the address.
- Password rule for create and update: at least 12 characters, at most 72 bytes
  (bcrypt ignores the rest), not containing a 3+ character piece of the account's name,
  username or email local part (case ignored), at least 5 different characters, and
  not a common root (`password`, `qwerty`, `admin`, `splyto`, `123456`, …) padded with
  fewer than 4 other letters. No forced upper case, digits or symbols (NIST SP 800-63B).
  Errors are `400` with one `error` sentence, as before.
- Needs the migration `sql/migrations/2026-12-06-admin-full-name.sql` before the backend
  that reads `full_name` is deployed.
