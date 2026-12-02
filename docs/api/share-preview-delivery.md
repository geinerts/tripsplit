# Share preview delivery — 2 November 2026

Goal: reduce preview transfer/encoding cost while preserving 1200×630 dimensions
and the existing invite validity checks. This cannot control WhatsApp's local
thumbnail/loading/cache behavior, and does not establish its root cause.

`share-image.php` retains PNG by default for existing links/cached HTML. For
`type=trip` or `type=invite`, optional `format=jpeg` selects a baseline JPEG at
quality 90. The updated invite page advertises this URL and matching Open Graph
MIME type. Friend/QR previews remain lossless PNG. Preview URL versions change to
trip5/myqr5 for newly fetched metadata; this cannot force-refresh existing chats.

PNG output drops the unnecessary alpha channel on an opaque canvas; JPEG uses
the same opaque canvas. Both include Content-Length. No public/static cache of
trip images is introduced: every image request still validates the invite and
trip output remains no-store. Revoked, expired, archived and directed invitations
still receive generic imagery. No invitation tokens appear in benchmark output.

Changes require backend/landing-page deployment; no mobile build change required.

## Local validation

- Five PHPUnit tests / 55 assertions pass: lossless PNG pixel comparison,
  dimensions, baseline JPEG, Open Graph MIME escaping, and trip media/invitation
  validity regressions. Changed PHP files pass lint and diff whitespace checks.
- Generic public friend image read (no user token): 51,382 bytes, approximately
  0.42s total in one request. This is not a measurement of the reported user's link.
- Local RGB PNG re-encoding: 51,382 → 46,395 bytes (9.7% smaller).
- Local photographic test cover (existing marketing artwork, not the real Greece
  trip): 541,081 → 115,156 bytes (78.7% smaller), same 1200×630 dimensions. One-run
  encoding times approximately 117ms PNG / 7ms JPEG; not a server benchmark.
- Fixtures/measurements: `output/design/share-preview-delivery/`.
- Not deployed. WhatsApp on-device before/after behavior remains unverified;
  already sent link cards may keep a cached preview despite the new image version.

## Centred invite card (7 November 2026)

WhatsApp's small card shows the middle square of the image. The invite card's logo and
trip name now stay inside the central 630 pixels, so they read in both card sizes. Long
names shrink to fit two lines, then end in `...`. Preview URLs use `trip6` for newly
fetched metadata. Friend and fallback cards don't change.

## Friend card in the bill style (29 November 2026)

WhatsApp picks the large or the small card itself; a site can't choose. The small card keeps
only the middle square, which cut the friend card's QR code and text in half. The friend card
now uses the quick split card's look (real ribbons, Inter) with the photo or initials, the name
and "Add me on SPLYTO" centred in the middle 630 pixels. The QR code is gone from the preview:
in a chat the link itself adds the friend. Preview URLs use `myqr6`.

## Drawing limit (30 November 2026)

Drawing a friend, trip or invite card costs real CPU and memory (decoding the trip
photo, PNG encoding) and needs no sign-in. `share-image.php` now draws at most 60
cards per client IP per minute (`share_image_render` in the request limiter). Over the
limit, or when the limiter is unavailable, it answers with the ready-made
`site/images/share/splyto-share-v2.jpg` (1200 x 630, cached 60 s) instead of drawing.
Quick split cards keep their own view limit. Card URLs and query fields are unchanged.

Since 2 December 2026 the drawing limit covers quick split cards too, and nothing is
drawn without it: an unknown or missing `type`, and a quick split whose code is invalid,
stopped or over its view limit, get the ready-made picture instead of a drawn fallback
card. Before this, those paths drew a card on every request with no limit.

## Friend card without words (1 December 2026)

Chat apps show the page title ("Add <name> on Splyto") under the image, so "Add me on" in
the image repeated it. The friend card now shows only a larger photo or initials, the name
and the logo, still inside the middle 630 pixels. Preview URLs use `myqr7`, so chat apps
fetch the new image. The page title, card URL and query fields are unchanged.
