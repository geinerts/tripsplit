# Trip reports, exports and the year summary

Status: approved by the owner on 2026-11-06. Needs the migration below before the
server is deployed, and the worker timer before any report is sent.

## Trip report email (free)

When `end_trip` succeeds, each current member gets one queued report. `end_trip`'s
request and response don't change. The worker `scripts/run_trip_report_delivery.php`
sends the queue, so finishing a trip never waits for a PDF or for email.

A member receives the email only if, when the worker runs:

- the account is active and its email is verified
- `email_trip_report_enabled` is on, which is the default
- the trip has at least one expense

Otherwise the row is marked `skipped` and nothing is sent. Each member gets one report
per trip. A failed send retries up to 5 times with growing delays, then is marked `failed`.
Rows are deleted after 30 days. PDFs are built when sending and never stored.

The attached PDF holds the trip's name, dates, destinations and totals, the recipient's
paid amount, share and balance, their settlements, spending by category and a member
table. It never holds bank details, payment links, email addresses, receipts or individual
expenses.

Trips closed from the admin panel send no report.

## Language

`POST set_account_locale` with `{"locale": "lv"}` returns `{ok: true, locale: "lv"}`. It
stores the app language in `trip_users.locale`. Unknown values become `en`, like the push
locale. The app sends it after sign-in and when the language changes. Reports use the
recipient's stored language. If none is stored they use the locale of the most recently
updated push token, then English.

## Notification preferences

`get_notification_preferences` and `update_notification_preferences` gain the flat boolean
`email_trip_report_enabled`. Older apps ignore it. Without the migration it reads as `true`
and changes are ignored.

## Premium

The two actions below are the features `trip_export` and `year_summary` in the server's
feature list. They check the requesting account, so the organizer's plan doesn't matter. The
detailed export is also allowed in a trip with [trip Premium](trip-premium.md).
When the account's `premium_access.features` entry is false, including for plan `unknown`,
they return:

```json
{"ok": false, "code": "premium_required", "error": "This feature requires Premium."}
```

with status 403. Premium never replaces the membership checks. The app shows these features
only when `features` allows them. With Premium for everyone switched on, every active
account is allowed. See [subscriptions](../architecture/subscriptions.md). There is no
purchase flow.

## Detailed export (Premium)

`GET trip_export?format=pdf|csv` with the usual `X-Trip-Id` header. Any current member can
export CSV for a trip of any status. PDF export requires a finished trip: status `settling`
or `archived`. An active or unknown status returns HTTP 409 with
`{"ok":false,"code":"trip_not_finished","error":"Finish the trip before exporting a PDF."}`.
The app offers PDF only for finished trips; the server also enforces this rule.
Limited to 20 requests per 15 minutes per account. Responses
are `Cache-Control: private, no-store`. The optional `locale` parameter takes a language
code and defaults to the stored language.

```json
{"ok": true, "filename": "splyto-rome-2026.pdf", "mime_type": "application/pdf",
 "content_base64": "..."}
```

Other `format` values return 400 `Unsupported export format.`

The PDF has the report above plus every expense and every confirmed payment. Each expense
has its date, description, category, payer, original amount, exchange rate, trip-currency
amount and each person's share.

The CSV is UTF-8 with a byte order mark and uses `;` as the separator, which opens in
columns in Excel under European regional settings. There is one row per expense and one
share column per person. Decimals use `.` and follow the currency's display decimals.
Text cells starting with `=`, `+`, `-`, `@`, tab or carriage return get a leading `'`, so a
spreadsheet can't run them as formulas.

## Year summary (free, behind a feature flag)

Changed on 2026-11-28 (owner approval): the year summary is free for every account and is
switched on with the server feature flag `year_summary` (see
[feature-flags.md](feature-flags.md)). It is no longer a Premium feature, so
`premium_access.features` no longer carries `year_summary`; older apps then hide their old
entry.

Available from 1 January 00:00 UTC through 31 March 23:59:59 UTC, for the previous
calendar year (owner decision, 2026-11-22). For example, January–March 2027 shows 2026.

- `me.features.year_summary` is `true` when the flag gives the account the feature and it is
  the season. An account with a grant for `year_summary` (testers) also gets it outside the
  season, with the current calendar year so far.
- `GET travel_year_summary` returns HTTP 403 with code `year_summary_unavailable` outside
  the season for accounts without a grant, and HTTP 403 with code `feature_disabled` when
  the flag does not give the account the feature.

`GET travel_year_summary` defaults to the season's year (for a tester outside the season,
the current year). The optional `year` must equal that year; other years return HTTP 400 `Invalid year.`. The existing
`available_years` field contains only that season's year, so there is no selector
for unfinished/current or older years. No response fields are added.

`GET travel_year_summary?year=2026` during January–March 2027 returns:

```json
{"ok": true, "summary": {
  "year": 2026,
  "available_years": [2026, 2025],
  "trip_count": 4,
  "days_away": 23,
  "expense_count": 120,
  "countries": [{"code": "IT", "name": "Italy"}],
  "cities": ["Rome"],
  "currency_code": "EUR",
  "total_share": 1234.56,
  "conversion_complete": true,
  "biggest_trip": {"name": "Rome", "share": 800.0},
  "top_category": {"key": "food", "share": 300.0},
  "top_companion": {"nickname": "Anna", "trip_count": 3}
}}
```

- `year` defaults to the previous UTC year and only that year can be requested in season.

Rules changed on 2026-12-05 (owner approval), so that everything describes the year itself:

- A trip of any status (active or finished) counts when its dates overlap the year. A trip
  without a start date counts when one of its expenses is dated in the year. The finish date
  never decides the year, so a past trip entered later does not count. A trip with no date in
  the year does not count.
- `days_away` merges overlapping trips and counts only days inside the year. A trip without
  dates uses the range of its expense dates in the year.
- `expense_count`, the amounts, the biggest trip and the top category use only the account's
  shares of expenses dated in the year, from the trips that count. A trip over New Year is
  split between the two years.
- Amounts include personal expenses (the summary shows the account's spending, while Home's
  share leaves them out). They are converted to the preferred currency like Home: each expense
  from its own currency at its expense date, falling back to the trip currency. If no rate can
  be fetched, that expense is left out of the amounts and `conversion_complete` is `false`.
  Null fields mean there's nothing to show.
- Countries and cities combine the destinations of the trips that count with the account's
  own travel map visits in that year.
- Rates are kept in `trip_fx_rate_cache`, since past rates don't change.

The summary is calculated on request and not stored. Limited to 30 requests per 15
minutes per account.

## Migration and deployment

Availability update deployed on 2026-11-22: `trip_reports_actions.php`,
`helper_premium.php` and the new `helper_year_summary_season.php`. No migration or
configuration change was needed. Server syntax and file hashes were verified; a
fresh process as `www-data` confirmed export access for three active accounts and
the year-summary flag hidden outside the season. The public API smoke check returned
the expected 404 JSON for an unknown action. The launch switch remains enabled.
The mobile PDF-choice restriction and localized availability messages are implemented
locally and require the next mobile build; existing builds already honor the server's
year-summary feature flag. No iOS/Android release was published by this change.

Validation: 21 targeted PHP tests (267 assertions) and 240 Flutter tests passed.
The full PHP suite ran 572 tests; its sole failure was a sandbox-denied local socket
in `JsonPhotoBodyTest`, which passed separately with socket access (29 assertions).
That full run also reported three warnings, one deprecation and one skipped test.
Flutter analysis retained the same 17 pre-existing diagnostics.

Run `sql/migrations/2026-11-06-add-trip-reports.sql` before the server is updated. It adds
`trip_report_deliveries`, `trip_fx_rate_cache`, `trip_users.locale` and
`trip_user_notification_preferences.email_trip_report_enabled`. The code tolerates the
migration being absent: no report is queued and the rest of `end_trip` works.

Install `ops/systemd/splyto-trip-report-delivery.{service,timer}` on the server. The server
needs the PHP extensions `dom`, `mbstring` and `gd`. dompdf is committed under
`api/lib/dompdf/`, so `git pull` still deploys everything.

## For the new privacy policy

- A new email purpose: the trip report, on by default, with a switch under Notifications.
- The PDF holds co-travellers' nicknames and amounts, and Resend processes it as an
  attachment.
- A sent email stays in the recipient's mailbox after a trip or account is deleted.
- `trip_report_deliveries` keeps trip id, account id and status for 30 days, with no PDF.
- The year summary combines an account's trips, places, spending and travel companions. It
  is calculated on request and not stored.

## Known limits

The PDF font, DejaVu Sans, covers all 15 app languages. Emoji and scripts such as Chinese in
names or notes don't render in the PDF. The CSV keeps them.

## Size limits (approved 30 November 2026)

- Category rows: custom categories are free text, so one trip can have thousands.
  Every report (emailed PDF and exports) lists the 29 largest categories and adds all
  others to one "Other" row, 30 rows at most; totals are unchanged.
- `trip_export` with `format=pdf` lists every expense and is drawn inside the
  request. Above 3000 expenses it answers
  `409 {"ok":false,"code":"trip_too_large_for_pdf","error":"This trip has too many expenses for a PDF. Export a CSV instead."}`.
  CSV export has no such limit.

## PDF load limits (approved 2 December 2026)

The detailed PDF grows with expenses times people (each row lists every share), and
Dompdf draws it inside the request, so a few parallel requests could hold every PHP
worker. Two limits now apply to `trip_export` with `format=pdf` only:

- Size is checked with two counts before anything is loaded: more than 3000 expenses,
  or more than 30000 expense share rows (`TRIP_EXPORT_PDF_MAX_SHARE_ROWS`, for example
  3000 expenses x 10 people), answers the same
  `409 {"ok":false,"code":"trip_too_large_for_pdf",...}` as before. The app already
  shows that message; no app change.
- One detailed PDF is drawn at a time per account (a MySQL named lock held for the
  request). A second PDF request from the same account while one is being drawn answers
  `429 {"ok":false,"error":"Too many requests. Try again later."}`, the shared
  rate-limit answer. The lock ends with the request, also after an error or timeout.

CSV export is unchanged.
