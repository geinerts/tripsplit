# Supported currencies and amounts

Status: approved by the owner on 2026-11-06. Needs the migration below before the
server is deployed.

## Currencies

Trips and expenses can use 120 currencies, listed in
`api/lib/helpers/helper_currency_catalog.php`. The profile's preferred currency can
use the same list, since each one has exchange rates. Requests with any other code
still return 400 `Unsupported currency code.`

`mobile/tool/generate_currencies.py` generates the app's and the server's lists from
one source. Currency names come from Unicode CLDR.

## Exchange rates

Rates come from Frankfurter v2, `GET /v2/rate/{from}/{to}?date=YYYY-MM-DD`. A date
ahead of the server's clock uses today's rate. If no rate can be fetched, the expense
request still returns 502 with the existing error.

The Bulgarian lev has no rates from 2026-01-01, when Bulgaria adopted the euro. From
that date it converts through its fixed rate of 1.95583 per euro.

## Amounts

API fields and their formats don't change. Amounts stay decimal numbers with two
places, and stored cents stay hundredths of a unit for every currency.

| Limit | Before | Now |
| --- | --- | --- |
| Expense amount in the request | 99,999,999 | 9,999,999,999 |
| Conversion result stored on the expense | Database error above about 10 billion | 400 `Converted amount is out of range.` |

The higher limit is what makes currencies like the Vietnamese dong usable: the old one
was only about €3,300. It needs these columns to be `BIGINT UNSIGNED`, so the migration
`sql/migrations/2026-11-06-widen-money-columns.sql` runs before the server is updated:

- `trip_expense_participants.owed_cents` and `split_value`
- `trip_settlements.amount_cents`
- `trip_payments.amount_cents`

## Decimals

Display only. Currencies like JPY, KRW and VND show no decimals, and the app's expense
amount field has no decimal key for them. Currencies with three decimals, like KWD and OMR, show
two, because amounts are stored in hundredths. A share that isn't a whole number stays
exact in storage, so totals still add up, and shows rounded.

Older app versions keep working, but they don't list the new currencies. A trip in one
of them shows its code rather than its name on those versions.

## Profile currency in the trips list

Approved by the owner on 2026-11-26. Each trip in `trips` already carried
`preferred_currency_code` (the user's profile currency) and `my_paid_preferred_cents`
(what the user paid, converted to it). It now also carries `my_owed_preferred_cents`:
the user's share (`my_owed_cents`) in the profile currency.

- Each expense's share is converted with that expense's own rate and date, the same way as
  `my_paid_preferred_cents`. The sum is then scaled to `my_owed_cents`, so it always
  describes the share the trip shows in its own currency.
- It equals `my_owed_cents` when the trip is in the profile currency, and is 0 when the
  share is 0.
- It is `null` when a rate can't be fetched or the share has no stored parts. The app then
  shows the totals per currency without a converted total, rather than a guessed one.
- Personal expenses stay out, as in `my_owed_cents`.

Older apps ignore the field. The Home screen shows the sum as an approximate total
("≈") in the profile currency, with the totals per trip currency under it.

## Rate storage and read budget (30 November 2026)

Rates for past days never change, so `fetch_historical_fx_rate()` stores every fetched
past-day rate in `trip_fx_rate_cache` and every request reads it from there first (the
year summary already did this). Read paths that convert many expenses at once (the
trips list totals in the profile currency) may call the rate provider at most 20 times
per request; beyond that the amount is returned as `null`, as when a rate is missing.
A rate that failed once is not asked for again in the same request. Adding or editing
an expense is not limited. Responses are unchanged.

## Today's rates and failed lookups (2 December 2026)

Only past-day rates were stored, so expenses dated today or later (which use today's
rate), and rates the provider failed to give, were asked for again on every trips list.
They are now kept in `trip_fx_rate_recent` for a short time and shared by every request:
today's rate for 1 hour, a failure for 15 minutes. Read paths (trips list totals) use a
remembered failure and return the amount as `null`, as before. Adding or editing an
expense ignores a remembered failure and asks the provider again, so a short provider
outage does not block expense writes for 15 minutes. Rows older than two days are
deleted by the API. Responses are unchanged.

Migration: `sql/migrations/2026-12-02-fx-rate-recent.sql`. Without it the code behaves
as before (per-request memo only).
