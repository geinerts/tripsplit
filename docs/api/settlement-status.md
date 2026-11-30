# Settlement status changes

Approved by the owner on 2026-11-30.

`mark_settlement_sent`, `cancel_settlement_sent` and `report_settlement_not_received`
use the same rate limits as `remind_settlement` (`trip_write_ip` and
`trip_write_user`), so over the limit they answer the usual
`429 {"ok":false,"error":"Too many requests..."}`.

The status change itself always happens. The notification to the other side
(`settlement_sent`, `settlement_sent_cancelled`, `settlement_not_received`) is sent
at most once per settlement and recipient every 15 minutes: if that person already
got one of these three for the same settlement in the last 15 minutes, no new
notification or push is created. Toggling sent and not sent back and forth therefore
cannot flood the other person or the push queue. Request and response fields are
unchanged.
