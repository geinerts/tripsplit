# Email password recovery and setup

Local implementation, 2026-10-04. This is the password slice of the owner's simplified
email-ownership approach, NOT a generic reauthentication grant for other sensitive actions.

## Contract

`forgot_password` accepts an email. Eligible accounts are active, have completed credential
enrollment and have a verified contact email. Social placeholder passwords do not prevent
recovery: an Apple/Google user can choose a Splyto password after proving email access.
Unverified accounts must complete the existing verification flow first. Provider links are
not changed, created or removed. No password capability is inferred from social membership.

Request limits run before user lookup, also for unknown addresses:

| Scope | Limit |
| --- | --- |
| Request IP | 10 per 15-minute fixed window |
| Request email from one network | 3 per hourly fixed window (since 2026-12-02) |
| Request email from any network | 20 per hourly fixed window (since 2026-12-02; before, 3) |
| Account delivery attempts | 60-second rolling cooldown, 3 per rolling hour |
| Confirmation IP | 20 per 15-minute fixed window |
| Confirmation token | 5 per 15-minute fixed window |

A global budget of 1000 links per rolling hour counts only links actually created for
eligible accounts (since 2026-11-19; raised from 100 on 2026-11-30, because about 34
attacker-owned verified accounts could use up 100 and block recovery for everyone).
It only bounds mail cost; reaching 100 in an hour is logged as an alert. Requests with
unknown or ineligible addresses do not count. Over budget the response is unchanged
(`ok: true`), no mail is sent and the server logs the event.

Since 2026-12-02 the budget refuses only repeat links: an account's first link in 24
hours always goes out, so attacker accounts that fill the budget cannot block a real
user's recovery. The per-email request limit is per email and network (3 per hour),
with a backstop of 20 per hour from any network, so one sender cannot make the owner's
own requests fail with 429. An IPv6 client counts as its /64 in every per-address limit.

Since 2026-11-30 the reset email is sent after the response has been returned
(`after_response()`, `fastcgi_finish_request()` under PHP-FPM). Since 2026-12-02 the
account lookup, the per-account and global limits and the link creation also run after
the response (`password_reset_issue_link()`), so the response time no longer shows
whether the address belongs to an eligible account.
Use the existing rate-limiter store. Recovery opts into fail-closed behavior if that table
is missing; other callers retain their previous default. Missing reset-state migration or
refresh-session storage also fails closed. Database/infrastructure errors do not grant access.

For valid input within limits, unknown/ineligible accounts, cooldown, success and delivery
failure return the same `{ok:true}` body. Rate limits return 429 independently of account
lookup. The lookup, limits and mail run after the response (see above).

Under the user-row lock, a current locking read checks recent attempts. A consistent-snapshot
read is insufficient under MySQL repeatable read: the concurrency tests caught duplicate
sends before it was changed to `FOR UPDATE`. A new request does not invalidate older links.
Failed delivery marks only the newly issued proof used and retains its attempt for the
cooldown/budget. Provider exception details are not returned. No real mail was sent in tests.

The random 256-bit token is emailed to the stored account address. Only its SHA-256 hash is
stored. A separate state hash binds it to user ID, normalized email, password hash, email
verification timestamp and enrollment flag. The one-hour expiry is UTC. Password rehash or
contact/verification changes can invalidate a pending proof; the user must request another.

`reset_password` requires the proof, not an existing session or old password. It locks the
user before the reset row, checks expiry/unused/state/active eligibility, then updates the
password, consumes all outstanding password-reset proofs for that user and revokes refresh
sessions in one transaction. Failure rolls all of these back. No new auth session is issued.
Sign in again using the new password or the previously linked provider.

## Mobile behavior

Profile shows Set password for `has_password: false`, Set or change password for
unknown, and Change password for true (see `credential-security.md`). Setup opens
the existing recovery screen with the account email read-only, no current password,
localized labels and Back to profile on success. Account switches prevent stale requests.
Requesting a link preserves the session; successful confirmation revokes old sessions.
The ordinary login-screen recovery entry stays available. Legacy accounts stay unknown
until a chosen password is saved or verified; social membership alone is not evidence.

## Rollout

1. Apply `sql/migrations/2026-10-04-password-reset-state.sql` once through the migration
   process before deploying the new backend. It adds a nullable column without deleting data.
2. Existing reset rows have NULL state bindings and will be rejected intentionally. Users
   must request a new link. Do not synthesize state bindings for old proofs.
3. Deploy the backend and mobile update; verify real delivery and completion for password,
   Google and Apple private-relay accounts. Never use real mail in the synthetic test suite.

No production deployment or migration was performed for this implementation.

## Verification and remaining work

- 29 tests / 300 assertions: success including social placeholder accounts, proof replay,
  expiry, inactive/unverified/guest accounts, changed credentials/email, malformed/unknown
  proofs, legacy proofs, missing schema/session storage, transaction rollback on injected
  reset/session write failure, cooldown, rolling budget, preserved prior links and mail failure.
- Run on SQLite/PHP 8.5.4 and isolated MySQL 8.4.11/PHP 8.3.35. MySQL fixtures apply the actual
  reset migration to the old minimal table. This is not a full production schema rehearsal.
- 15 MySQL races / 60 worker requests: repeated requests send once; same or different valid
  proofs yield one password mutation. Real limiter SQL has separate MySQL threshold,
  subject-isolation and missing-storage tests; handler tests stub rate limiting and delivery.
- Full PHP 247 tests / 1914 assertions, full Flutter 86 tests passed. No HTTP/device/provider
  email end-to-end test, production data or external service access in these checks.
- Access tokens already issued may remain valid for their existing lifetime (default 900s).
  Concurrent login/refresh vs reset, other pending email/account-action proofs, durable
  asynchronous delivery/timing protection and failure monitoring remain SEC-05 work.
- A subsequent local batch removed email changes and the social deactivation exemption,
  (self-service deactivation was later removed too); see `account-lifecycle-link-security.md`.
  Review deletion/reactivation's existing emailed proofs separately. Additional provider
  linking and native provider reauthentication are deferred, not silently enabled.
