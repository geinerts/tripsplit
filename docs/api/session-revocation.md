# Session revocation

Access tokens contain a signed `sid` identifying their refresh-token row. Each
authentication validates the row's owner, expiry and revocation state. Tokens
without `sid` fail closed. The public response shape and mobile storage format
are unchanged; existing clients can exchange a still-valid refresh token.

## Security events

- Password reset, password change, credential enrollment and deletion
  revoke the existing refresh rows, invalidating their access
  tokens as well.
- Password change issues a replacement session inside the same transaction.
- The same events, plus admin "sign out everywhere", also deactivate every push
  token of the account (`revoke_sessions_and_push_for_user`). Push tokens belong
  to the user, so otherwise a signed-out device kept receiving notifications. A device that stays signed in registers again; the app forces
  this right after a password change.
- Push tokens are also tied to the session that registered them (approved
  2 December 2026). `register_push_token` stores the access token's `sid` with the
  push token; refresh rotation moves it to the new row. Delivery uses only tokens
  whose session is live (not revoked, not expired), so a device stops getting pushes
  when its session ends by logout, expiry or the session limit, even if nothing
  switched the token off. Tokens registered before this change have no session and
  stay account-wide until the app registers again, which it does on every start.
  Request and response fields are unchanged. Consequence: a device that has not
  opened the app for longer than the refresh lifetime (30 days by default), and so
  must sign in again, no longer receives pushes. Migration:
  `sql/migrations/2026-12-02-push-token-session.sql`; without it nothing changes.
- Logout invalidates access bound to the submitted refresh row. Session-limit
  eviction also invalidates access belonging to the evicted row.
- `logout_session` (added 2026-12-01) accepts an optional `push_token` next to
  `refresh_token`. When it belongs to the account that owns the refresh row, it
  is switched off, so the device stops receiving that account's pushes even if
  the app's separate `unregister_push_token` call failed. The owner is found
  whatever the row's state, so an app can repeat a logout whose answer it never
  received. The answer is still always `{"ok": true}`; older apps omit the field.
- Refresh rotates the row and invalidates the preceding access token. Mobile
  clients already serialize refresh and retry an unauthorized request.
- Authenticated credential changes recheck the session after locking the user,
  rejecting a request admitted before a concurrent security event.

## Transaction ordering

Password login verifies credentials again under the user lock, and creates its
session before releasing that lock. Apple/Google sign-in locks the user before
rechecking the linked identity and issues its session before committing.
Refresh first discovers the owner, locks the user, then locks and revalidates
the refresh row. Credential and lifecycle mutations use the same user-first
ordering. Refresh cleanup is scoped to that user to avoid cross-account locks.

If login/refresh wins the race, a subsequent security event revokes the newly
created row. If the security event wins, old credentials/refresh cannot create
a replacement session. A genuinely new Apple/Google authentication after a
password reset remains valid; the provider is an independent sign-in method.

## Release and validation

No schema migration or secret rotation is required. Deploy the token helper and
all auth callers together; do not roll back to code accepting unbound tokens.
Unauthenticated users and invalidated refresh sessions must sign in again.
Missing/unreadable session storage denies access rather than trusting a token.

Tests cover reset, deletion, password change, logout, rotation,
replay, expiry, wrong owner, legacy-token refresh and session-limit eviction.
The isolated MySQL suite races password login and refresh against real reset
and deletion handlers. No production user is changed by these tests.

This does not retroactively cancel requests that already passed authorization,
erase offline data on an unreachable device, or revoke independent provider
sessions. Endpoint-specific transaction authorization, shared-data retention and
real-device/provider end-to-end checks remain separate release concerns.
