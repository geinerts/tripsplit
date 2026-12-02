# Friend invites

Approved by the owner on 2026-11-30. Since 2026-11-19 users cannot be searched;
new friends are added by QR code or friend link (`docs/api/registration-security.md`).

## Who can be invited

`POST send_friend_invite {user_id}` is allowed only when the sender has a known path
to that person:

- the sender opened that person's friend link or QR code with
  `POST resolve_friend_link` within the last hour (stored in
  `trip_friend_link_resolutions`, one row per sender and person);
- they share a trip (both in `trip_members` of one trip); or
- a friend row already exists between them that is pending or accepted (for example
  the person already invited the sender, which accepts both ways as before).

Without a path the answer is `404 {"ok":false,"error":"User not found."}`, exactly
as for an ID that does not exist, and nothing is stored or sent. The request and
response fields are unchanged, so the app needs no update. Old QR codes that carry a
bare numeric ID (made by early builds) no longer work; current builds use tokens.

## After a refusal

`trip_friends.closed_by` records who closed a request: the person who rejected it,
the sender who cancelled it, or the friend who removed the other. If the person
being invited rejected or removed the sender less than 30 days ago, a new invite
from that sender answers `409 {"ok":false,"error":"Invite already sent."}` and sends
no notification. Cancelling your own invite does not block you. Rows closed before
this change have no `closed_by` and are not blocked.

## Notifications per sender (approved 2 December 2026)

Cancelling your own invite does not block you, so a sender could cancel and send again
in a loop and push a notification to the same person every minute; the person never
saw a pending invite to refuse. Now one sender causes at most 3 `friend_invite_received`
notifications (in-app and push) to one person per UTC day
(`FRIEND_INVITE_NOTIFICATIONS_PER_PAIR_PER_DAY`, `friend_invite_notify_pair` in the
request limiter). Beyond that the invite is still stored and shown as pending, and the
answer is unchanged (`200`, `status: "pending"`); only the notification is left out.
Accepting an invite (`friend_invite_accepted`) is not counted.

## Data

Migration `sql/migrations/2026-11-30-friend-invite-guards.sql` adds
`trip_friend_link_resolutions` (deleted with either account, and on account erasure)
and `trip_friends.closed_by`. Stale resolution rows are removed when the same sender
opens another link.
