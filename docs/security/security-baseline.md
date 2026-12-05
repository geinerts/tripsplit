# Splyto security baseline

Last targeted review: 2026-10-25. Historical audits describe the state at their
original dates; they are not a current list of unpatched findings. See
`admin-api-boundary.md` for the current admin boundary and its deployment checks.

The 2026-10-26 cover ownership, revoked invite preview and registration verification
fixes are locally tested but not yet deployed; see
[scope and verification](trip-media-registration-fixes.md).

## Trust boundaries

- Mobile clients are untrusted. Every read and mutation must be authorized by the API.
- `splyto.eu` and `ops.splyto.eu` accept web traffic only through Cloudflare.
- Production secrets live in `/etc/splyto/splyto.env` and `/etc/splyto/keys`, outside the web root.
- The ops Today page reads Sentry server-side with `TRIP_SENTRY_API_TOKEN` from that file
  (only the `event:read` scope). The token is sent only to an https `sentry.io` host, with
  redirects off, and is never logged or returned to the browser.
- MySQL listens on localhost only. SSH accepts keys for `splytoadmin` only.

## Enforced controls

- Cloudflare IP allowlist blocks direct origin access with HTTP 403.
- Admin API routes are restricted to the dedicated HTTPS admin virtual host;
  cookie-authenticated POST requests additionally require the same origin.
- Cloudflare Access protects the whole `ops.splyto.eu` host (checked 2026-12-04).
  One self-hosted Access application covers the host with no path, with a single
  Allow policy for named admin email addresses (no domain or "Everyone" rules, no
  Bypass) and One-time PIN login, 24-hour session. Without an Access session,
  `/`, `/admin2/`, `/admin/` and the admin API all answer 302 to the Access login;
  the public `splyto.eu` API is unaffected. The Access application had been deleted
  earlier, which left the admin login page public (HTTP 200) until it was re-created
  that day. Check after any Cloudflare change: a 200 from `ops.splyto.eu` without
  an Access session means Access is off.
- Legacy `X-Admin-Key` API actions are not routable.
- Admin session cookies are Secure, HttpOnly and SameSite=Strict.
- Only SHA-256 hashes of admin session tokens are stored in MySQL.
- Admin TOTP secrets are encrypted with AES-256-GCM and a key outside the database.
- Access tokens expire quickly; refresh tokens are random, hash-stored and rotated.
- Android backups and cleartext HTTP are disabled.
- App caches are cleared on logout and exclude payment profile details.
- Offline caches and queues are account/API-host scoped and protected against stale login generations. Legacy unowned queues are quarantined for recovery, never automatically replayed; see the migration notes for their retention exception.
- In-app feedback was removed on 2026-11-12 (no stored submissions). Nginx still denies `/uploads/feedback/`.
- Receipt storage is not publicly served. Authorized API responses issue short-lived signed image URLs; new attachments are bound to the uploader.
- Receipt delivery has both positive (valid image) and negative (unsigned/direct storage) checks. An unsigned 404 alone does not demonstrate working receipt delivery.
- Admin action arguments are encoded as data, not executable inline handlers.
- Upload, log and backup filesystem permissions use least-readable modes.
- HSTS, nosniff, frame, referrer and permissions headers are set by Nginx.
- UFW, Fail2ban and unattended security updates are enabled.
- Security limits fail closed (2026-11-20): every `enforce_rate_limit` and the daily
  upload quota answer 503 when their table is missing or a limit setting is zero or
  negative, instead of letting the request through. The refusal is logged. The admin
  System page shows "Security limits", and `scripts/check_security_limits.php` exits 1
  when a limit table is missing; run it after deploys and database restores.

## Required operations

1. Keep Cloudflare proxy enabled for both public hostnames.
2. Update `ops/nginx/cloudflare-origin-only.conf` if Cloudflare changes its published ranges.
3. Run `nginx -t` before every Nginx reload.
4. Before release, enroll every active admin account in TOTP, establish recovery,
   and finish the factor-lifecycle hardening. The owner deferred this work on
   2026-10-25; the one active production administrator currently has TOTP disabled.
5. Rotate a secret immediately after suspected exposure; never paste secret values into tickets or chat.
6. Run PHPUnit, Flutter tests, Flutter analyze, Gitleaks and Composer audit before a release.

## Remaining priority work

1. Complete real-device session-revocation checks. Session-bound access-token
   revocation and account-scoped offline storage have automated regression
   coverage. Signed receipt URLs remain bearer capabilities until expiry.
2. Encrypt backups, include protected external configuration/key material and
   send them to an isolated offsite account with tested restore procedures.
   The owner confirmed on 2026-10-25 that the offsite destination is not yet created.
3. Keep the already separated runtime, migration and backup database privileges
   restricted; the current grants were rechecked on 2026-10-25. See
   `../operations/database-access.md` for scope and limits.
4. Replace local SharedPreferences snapshots with an encrypted database if long-term offline storage is required.
5. Add Cloudflare Authenticated Origin Pulls or migrate the origin to Cloudflare Tunnel.
6. Complete the deferred administrator MFA/recovery work before release; enabled
   factor replacement and old-session invalidation still need fixes. No MFA
   changes or enrollment were applied in the 2026-10-25 boundary batch.
