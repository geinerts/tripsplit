#!/usr/bin/env bash
set -euo pipefail

# Runs against staging by default. It creates test accounts and trips, so production
# needs ALLOW_PRODUCTION_SMOKE=1 on purpose.
BASE_URL="${BASE_URL:-https://staging.splyto.eu/api/api.php}"
if [[ "$BASE_URL" == https://splyto.eu/* || "$BASE_URL" == https://www.splyto.eu/* ]] && [[ "${ALLOW_PRODUCTION_SMOKE:-}" != "1" ]]; then
  echo "Refusing to create test data on production. Set ALLOW_PRODUCTION_SMOKE=1 if you really mean it." >&2
  exit 1
fi
SITE_URL="${BASE_URL%/api/api.php}"
RUN_ID="${RUN_ID:-$(date -u +%Y%m%d%H%M%S)}"
PASSWORD="${PASSWORD:-Smoke!123A}"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

DEVICE_A="$(openssl rand -hex 32)"
DEVICE_B="$(openssl rand -hex 32)"
DEVICE_B_LOGIN2="$(openssl rand -hex 32)"

USER_A_EMAIL="smoke+a_${RUN_ID}@example.test"
USER_B_EMAIL="smoke+b_${RUN_ID}@example.test"

USER_A_ID=""
USER_B_ID=""
ACCESS_A=""
ACCESS_B=""
REFRESH_A=""
REFRESH_B=""
TRIP_PRIVATE_ID=""
TRIP_SHARED_ID=""
SETTLEMENT_ID=""
EXPENSE_ID=""
TEMP_EXPENSE_ID=""

LAST_STATUS=""
LAST_HEADERS=""
LAST_BODY=""
LAST_REQUEST_ID=""

log() {
  printf '[p0-smoke] %s\n' "$*"
}

fail() {
  printf '[p0-smoke][FAIL] %s\n' "$*" >&2
  if [[ -n "${LAST_BODY:-}" && -f "${LAST_BODY:-}" ]]; then
    printf '[p0-smoke][FAIL] Last response body: %s\n' "$(cat "$LAST_BODY")" >&2
  fi
  exit 1
}

ensure_cmd() {
  command -v "$1" >/dev/null 2>&1 || fail "Missing command: $1"
}

api_request() {
  local method="$1"
  local action="$2"
  local device_token="$3"
  local access_token="${4:-}"
  local trip_id="${5:-}"
  local body_json="${6:-}"
  local mutation_id="${7:-}"

  local request_id="smoke_${RUN_ID}_${action}_$RANDOM"
  local url="${BASE_URL}?action=${action}"
  if [[ -n "$trip_id" ]]; then
    url="${url}&trip_id=${trip_id}"
  fi

  local headers_file="${TMP_DIR}/${request_id}.headers"
  local body_file="${TMP_DIR}/${request_id}.body"
  local -a args=(
    -sS
    -D "$headers_file"
    -o "$body_file"
    -w "%{http_code}"
    -H "Accept: application/json"
    -H "X-Device-Token: ${device_token}"
    -H "X-Request-Id: ${request_id}"
  )

  if [[ -n "$access_token" ]]; then
    args+=(-H "Authorization: Bearer ${access_token}")
  fi
  if [[ -n "$mutation_id" ]]; then
    args+=(-H "X-Client-Mutation-Id: ${mutation_id}")
  fi

  if [[ "$method" == "POST" ]]; then
    args+=(
      -X POST
      -H "Content-Type: application/json"
      --data "$body_json"
    )
  else
    args+=(-X GET)
  fi

  local status
  status="$(curl "${args[@]}" "$url")"
  LAST_STATUS="$status"
  LAST_HEADERS="$headers_file"
  LAST_BODY="$body_file"
  LAST_REQUEST_ID="$request_id"
}

assert_status() {
  local expected="$1"
  [[ "$LAST_STATUS" == "$expected" ]] || fail "Expected HTTP $expected, got $LAST_STATUS"
}

assert_status_one_of() {
  local got="$LAST_STATUS"
  local ok="0"
  local expected
  for expected in "$@"; do
    if [[ "$got" == "$expected" ]]; then
      ok="1"
      break
    fi
  done
  [[ "$ok" == "1" ]] || fail "Expected HTTP one of [$*], got $got"
}

json_get() {
  local query="$1"
  jq -er "$query" "$LAST_BODY"
}

assert_request_id_echo() {
  local echoed
  echoed="$(awk -F': ' 'tolower($1)=="x-request-id"{gsub("\r","",$2); print $2}' "$LAST_HEADERS" | tail -n 1)"
  [[ -n "$echoed" ]] || fail "Response missing X-Request-Id header"
  [[ "$echoed" == "$LAST_REQUEST_ID" ]] || fail "X-Request-Id mismatch. sent=$LAST_REQUEST_ID got=$echoed"
}

register_user() {
  local label="$1"
  local last_name="$2"
  local device_token="$3"
  local email="$4"
  local first_name="Smoke"
  local nickname="smoke_${label}_${RUN_ID}"

  api_request "GET" "register_proof" "$device_token" "" "" ""
  assert_status "200"
  local register_proof
  register_proof="$(json_get '.register_proof')"

  local body
  body="$(jq -nc \
    --arg fn "$first_name" \
    --arg ln "$last_name" \
    --arg nn "$nickname" \
    --arg em "$email" \
    --arg pw "$PASSWORD" \
    --arg dt "$device_token" \
    --arg rp "$register_proof" \
    '{first_name:$fn,last_name:$ln,nickname:$nn,email:$em,password:$pw,device_token:$dt,register_proof:$rp,website:""}')"

  api_request "POST" "register" "$device_token" "" "" "$body"
  assert_status "200"
  assert_request_id_echo
}

main() {
  ensure_cmd curl
  ensure_cmd jq
  ensure_cmd openssl

  log "Run id: $RUN_ID"
  log "Base URL: $BASE_URL"

  log "Register user A"
  register_user "A" "Alpha" "$DEVICE_A" "$USER_A_EMAIL"
  USER_A_ID="$(json_get '.me.id')"
  ACCESS_A="$(json_get '.auth.access_token')"
  REFRESH_A="$(json_get '.auth.refresh_token')"

  log "Register user B"
  register_user "B" "Beta" "$DEVICE_B" "$USER_B_EMAIL"
  USER_B_ID="$(json_get '.me.id')"
  ACCESS_B="$(json_get '.auth.access_token')"
  REFRESH_B="$(json_get '.auth.refresh_token')"

  log "Create private trip for A (data isolation baseline)"
  local create_private_body
  create_private_body="$(jq -nc --arg name "Smoke Private ${RUN_ID}" '{name:$name,member_ids:[]}')"
  api_request "POST" "create_trip" "$DEVICE_A" "$ACCESS_A" "" "$create_private_body"
  assert_status "200"
  TRIP_PRIVATE_ID="$(json_get '.trip.id')"

  log "Create shared trip for A+B (happy path)"
  local create_shared_body
  create_shared_body="$(jq -nc --arg name "Smoke Shared ${RUN_ID}" '{name:$name,member_ids:[]}')"
  api_request "POST" "create_trip" "$DEVICE_A" "$ACCESS_A" "" "$create_shared_body"
  assert_status "200"
  assert_request_id_echo
  TRIP_SHARED_ID="$(json_get '.trip.id')"

  # Only friends can be invited by id (docs/api/trip-invitations.md); B joins by link.
  log "Invite link: A shares the trip, B previews and joins"
  api_request "POST" "create_trip_invite" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "{}"
  assert_status "200"
  local invite_token preview_nonce
  invite_token="$(json_get '.invite_token')"
  api_request "POST" "preview_trip_invite" "$DEVICE_B" "$ACCESS_B" "" "$(jq -nc --arg t "$invite_token" '{invite_token:$t}')"
  assert_status "200"
  preview_nonce="$(json_get '.invite.preview_nonce')"
  api_request "POST" "join_trip_invite" "$DEVICE_B" "$ACCESS_B" "" \
    "$(jq -nc --arg t "$invite_token" --arg n "$preview_nonce" '{invite_token:$t,preview_nonce:$n}')"
  assert_status "200"

  log "Data isolation: B must NOT access A private trip"
  api_request "GET" "workspace_snapshot" "$DEVICE_B" "$ACCESS_B" "$TRIP_PRIVATE_ID" ""
  assert_status "403"

  log "Data isolation: B trips list must NOT include A private trip"
  api_request "GET" "trips" "$DEVICE_B" "$ACCESS_B" "" ""
  assert_status "200"
  local private_count
  private_count="$(jq -r --argjson tid "$TRIP_PRIVATE_ID" '[.trips[] | select(.id == $tid)] | length' "$LAST_BODY")"
  [[ "$private_count" == "0" ]] || fail "User B can see private trip of user A"

  log "Happy path: A adds shared expense"
  local add_expense_body
  add_expense_body="$(jq -nc \
    --arg amount "40.00" \
    --arg note "Smoke expense ${RUN_ID}" \
    --arg date "$(date +%F)" \
    --argjson user_a "$USER_A_ID" \
    --argjson user_b "$USER_B_ID" \
    '{amount:$amount,category:"food",note:$note,date:$date,participants:[$user_a,$user_b],split_mode:"equal"}')"
  api_request "POST" "add_expense" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$add_expense_body"
  assert_status "200"
  EXPENSE_ID="$(json_get '.expense_id')"

  log "Happy path: A edits shared expense"
  local update_expense_body
  update_expense_body="$(jq -nc \
    --argjson id "$EXPENSE_ID" \
    --arg amount "44.00" \
    --arg note "Smoke expense edited ${RUN_ID}" \
    --arg date "$(date +%F)" \
    --argjson user_a "$USER_A_ID" \
    --argjson user_b "$USER_B_ID" \
    '{id:$id,amount:$amount,category:"food",note:$note,date:$date,participants:[$user_a,$user_b],split_mode:"equal"}')"
  api_request "POST" "update_expense" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$update_expense_body"
  assert_status "200"

  log "Happy path: A adds and deletes a temporary expense"
  local temp_expense_body
  temp_expense_body="$(jq -nc \
    --arg amount "1.00" \
    --arg note "Smoke temp delete ${RUN_ID}" \
    --arg date "$(date +%F)" \
    --argjson user_a "$USER_A_ID" \
    --argjson user_b "$USER_B_ID" \
    '{amount:$amount,category:"other",note:$note,date:$date,participants:[$user_a,$user_b],split_mode:"equal"}')"
  api_request "POST" "add_expense" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$temp_expense_body"
  assert_status "200"
  TEMP_EXPENSE_ID="$(json_get '.expense_id')"

  local delete_expense_body
  delete_expense_body="$(jq -nc --argjson id "$TEMP_EXPENSE_ID" '{id:$id}')"
  api_request "POST" "delete_expense" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$delete_expense_body"
  assert_status "200"

  log "Happy path: B can see shared expense"
  api_request "GET" "list_expenses" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" ""
  assert_status "200"
  local expense_count
  expense_count="$(jq -r '.expenses | length' "$LAST_BODY")"
  [[ "$expense_count" -ge 1 ]] || fail "No expenses visible for user B in shared trip"

  log "Personal expense: B sees only amount, date and payer of A's personal expense"
  local personal_body personal_id
  personal_body="$(jq -nc --arg note "Smoke personal ${RUN_ID}" --arg date "$(date +%F)" --argjson user_a "$USER_A_ID" \
    '{amount:"7.00",category:"other",note:$note,date:$date,participants:[$user_a],split_mode:"equal",is_personal:true}')"
  api_request "POST" "add_expense" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$personal_body"
  assert_status "200"
  personal_id="$(json_get '.expense_id')"
  api_request "GET" "list_expenses" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" ""
  assert_status "200"
  [[ "$(jq -r --argjson id "$personal_id" '[.expenses[] | select(.id == $id)][0].locked' "$LAST_BODY")" == "true" ]] \
    || fail "B's copy of A's personal expense is not locked"
  ! grep -q "Smoke personal ${RUN_ID}" "$LAST_BODY" || fail "B can read the note of A's personal expense"
  api_request "POST" "delete_expense" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$(jq -nc --argjson id "$personal_id" '{id:$id}')"
  assert_status "200"

  # Quick splits take friends only; sharing a trip lets A invite B (docs/api/friend-invites.md).
  log "Friends: A invites B, B accepts"
  local friend_request_id
  api_request "POST" "send_friend_invite" "$DEVICE_A" "$ACCESS_A" "" "$(jq -nc --argjson id "$USER_B_ID" '{user_id:$id}')"
  assert_status "200"
  friend_request_id="$(json_get '.request_id')"
  api_request "POST" "respond_friend_invite" "$DEVICE_B" "$ACCESS_B" "" \
    "$(jq -nc --argjson id "$friend_request_id" '{request_id:$id,accept:true}')"
  assert_status "200"

  log "Quick split: A splits a bill with B, B sees it, the share link works until stopped"
  local quick_body quick_id share_url page_status
  quick_body="$(jq -nc --arg note "Smoke quick ${RUN_ID}" --arg date "$(date +%F)" \
    --argjson user_a "$USER_A_ID" --argjson user_b "$USER_B_ID" \
    '{amount:30,currency_code:"EUR",note:$note,category:"food",date:$date,paid_by:"me",
      people:[{key:"me",user_id:$user_a},{key:"b",user_id:$user_b}],split_mode:"equal",participants:["me","b"]}')"
  api_request "POST" "add_quick_split" "$DEVICE_A" "$ACCESS_A" "" "$quick_body"
  assert_status "200"
  quick_id="$(json_get '.quick_split.id')"
  api_request "POST" "get_quick_split" "$DEVICE_B" "$ACCESS_B" "" "$(jq -nc --argjson id "$quick_id" '{id:$id}')"
  assert_status "200"
  [[ "$(json_get '[.quick_split.people[].amount] | add')" == "30" ]] || fail "Quick split shares do not add up to the total"
  api_request "POST" "share_quick_split" "$DEVICE_A" "$ACCESS_A" "" "$(jq -nc --argjson id "$quick_id" '{id:$id}')"
  assert_status "200"
  share_url="$(json_get '.share.url')"
  share_url="${SITE_URL}/split?${share_url#*\?}"
  page_status="$(curl -sS -o "${TMP_DIR}/split.html" -w '%{http_code}' "$share_url")"
  [[ "$page_status" == "200" ]] && grep -q "Smoke quick ${RUN_ID}" "${TMP_DIR}/split.html" \
    || fail "Shared quick split page did not show the bill (HTTP $page_status)"
  api_request "POST" "revoke_quick_split_share" "$DEVICE_A" "$ACCESS_A" "" "$(jq -nc --argjson id "$quick_id" '{id:$id}')"
  assert_status "200"
  page_status="$(curl -sS -o /dev/null -w '%{http_code}' "$share_url")"
  [[ "$page_status" == "404" ]] || fail "Stopped share link still answers HTTP $page_status"

  log "Payment request: A requests part of B's outstanding balance"
  local request_payment_body request_mutation_id payment_request_id replayed_payment_request_id
  request_payment_body="$(jq -nc \
    --argjson from_user_id "$USER_B_ID" \
    --arg amount "5.00" \
    '{from_user_id:$from_user_id,amount:$amount,note:"Smoke request"}')"
  request_mutation_id="smoke_payment_request_${RUN_ID}"
  api_request "POST" "create_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$request_payment_body" "$request_mutation_id"
  assert_status "200"
  payment_request_id="$(json_get '.payment_id')"

  log "Payment request: identical mutation is replayed without a duplicate"
  api_request "POST" "create_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$request_payment_body" "$request_mutation_id"
  assert_status "200"
  replayed_payment_request_id="$(json_get '.payment_id')"
  [[ "$replayed_payment_request_id" == "$payment_request_id" ]] || fail "Idempotent replay returned another payment id"
  local replay_count
  replay_count="$(jq -r --argjson pid "$payment_request_id" '[.payments[] | select(.id == $pid)] | length' "$LAST_BODY")"
  [[ "$replay_count" == "1" ]] || fail "Idempotent replay duplicated the payment request"

  log "Payment request: requester cannot mark their own request as paid"
  local payment_action_body
  payment_action_body="$(jq -nc --argjson payment_id "$payment_request_id" '{payment_id:$payment_id}')"
  api_request "POST" "mark_trip_payment_request_sent" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$payment_action_body"
  assert_status "403"

  log "Payment request: amount above outstanding balance is rejected"
  local excessive_request_body
  excessive_request_body="$(jq -nc \
    --argjson from_user_id "$USER_B_ID" \
    '{from_user_id:$from_user_id,amount:"999.00"}')"
  api_request "POST" "create_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$excessive_request_body" "smoke_payment_excess_${RUN_ID}"
  assert_status "409"

  log "Payment request: B pays outside Splyto and marks the request as paid"
  api_request "POST" "mark_trip_payment_request_sent" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" "$payment_action_body"
  assert_status "200"

  log "Payment request: A confirms receiving the payment"
  api_request "POST" "confirm_trip_payment_received" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$payment_action_body"
  assert_status "200"

  log "Payment request: B can decline a new request"
  local decline_request_body decline_request_id decline_action_body
  decline_request_body="$(jq -nc \
    --argjson from_user_id "$USER_B_ID" \
    '{from_user_id:$from_user_id,amount:"3.00",note:"Smoke decline"}')"
  api_request "POST" "create_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$decline_request_body" "smoke_payment_decline_${RUN_ID}"
  assert_status "200"
  decline_request_id="$(json_get '.payment_id')"
  decline_action_body="$(jq -nc --argjson payment_id "$decline_request_id" '{payment_id:$payment_id}')"
  api_request "POST" "decline_trip_payment_request" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" "$decline_action_body"
  assert_status "200"

  log "Payment request: A can cancel a new request"
  local cancel_request_body cancel_request_id cancel_action_body
  cancel_request_body="$(jq -nc \
    --argjson from_user_id "$USER_B_ID" \
    '{from_user_id:$from_user_id,amount:"2.00",note:"Smoke cancel"}')"
  api_request "POST" "create_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$cancel_request_body" "smoke_payment_cancel_${RUN_ID}"
  assert_status "200"
  cancel_request_id="$(json_get '.payment_id')"
  cancel_action_body="$(jq -nc --argjson payment_id "$cancel_request_id" '{payment_id:$payment_id}')"
  api_request "POST" "cancel_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$cancel_action_body"
  assert_status "200"

  log "Happy path: A and B mark ready to settle"
  api_request "POST" "set_ready_to_settle" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" '{"ready":true}'
  assert_status "200"
  api_request "POST" "set_ready_to_settle" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" '{"ready":true}'
  assert_status "200"

  log "Payment request: unresolved request blocks final settlement"
  local blocking_request_body blocking_request_id blocking_action_body
  blocking_request_body="$(jq -nc \
    --argjson from_user_id "$USER_B_ID" \
    '{from_user_id:$from_user_id,amount:"1.00",note:"Smoke settlement blocker"}')"
  api_request "POST" "create_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$blocking_request_body" "smoke_payment_block_${RUN_ID}"
  assert_status "200"
  blocking_request_id="$(json_get '.payment_id')"
  blocking_action_body="$(jq -nc --argjson payment_id "$blocking_request_id" '{payment_id:$payment_id}')"
  api_request "POST" "end_trip" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" '{}'
  assert_status "409"
  api_request "POST" "cancel_trip_payment_request" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$blocking_action_body"
  assert_status "200"

  log "Happy path: A ends trip (settling flow starts)"
  api_request "POST" "end_trip" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "{}"
  assert_status "200"
  local settlements_len
  settlements_len="$(jq -r '.settlements | length' "$LAST_BODY")"
  if [[ "$settlements_len" -gt 0 ]]; then
    SETTLEMENT_ID="$(jq -r '.settlements[0].id' "$LAST_BODY")"
  fi

  if [[ -n "$SETTLEMENT_ID" && "$SETTLEMENT_ID" != "null" ]]; then
    log "Happy path: B marks settlement as sent"
    local sent_body
    sent_body="$(jq -nc --argjson settlement_id "$SETTLEMENT_ID" '{settlement_id:$settlement_id}')"
    api_request "POST" "mark_settlement_sent" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" "$sent_body"
    assert_status "200"

    log "Dispute flow: B can cancel sent status"
    api_request "POST" "cancel_settlement_sent" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" "$sent_body"
    assert_status "200"

    log "Dispute flow: A can report transfer not received"
    api_request "POST" "mark_settlement_sent" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" "$sent_body"
    assert_status "200"
    api_request "POST" "report_settlement_not_received" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$sent_body"
    assert_status "200"

    log "Happy path: B marks settlement as sent again"
    api_request "POST" "mark_settlement_sent" "$DEVICE_B" "$ACCESS_B" "$TRIP_SHARED_ID" "$sent_body"
    assert_status "200"

    log "Happy path: A confirms settlement received"
    local confirm_body
    confirm_body="$(jq -nc --argjson settlement_id "$SETTLEMENT_ID" '{settlement_id:$settlement_id}')"
    api_request "POST" "confirm_settlement_received" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" "$confirm_body"
    assert_status "200"
  else
    log "No settlements generated (trip may already be balanced)."
  fi

  log "Audit history: trip activity contains critical events"
  api_request "GET" "list_trip_activity" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" ""
  assert_status "200"
  local activity_count
  activity_count="$(jq -r '.events | length' "$LAST_BODY")"
  [[ "$activity_count" -ge 5 ]] || fail "Expected critical trip activity events, got $activity_count"

  log "Notifications: A can open trip notifications feed"
  api_request "GET" "list_notifications" "$DEVICE_A" "$ACCESS_A" "$TRIP_SHARED_ID" ""
  assert_status "200"

  log "Token stability: valid refresh rotates tokens"
  local refresh_body
  refresh_body="$(jq -nc --arg rt "$REFRESH_A" '{refresh_token:$rt}')"
  api_request "POST" "refresh_session" "$DEVICE_A" "$ACCESS_A" "" "$refresh_body"
  assert_status "200"
  ACCESS_A="$(json_get '.auth.access_token')"
  REFRESH_A="$(json_get '.auth.refresh_token')"

  log "Token stability: new access token works"
  api_request "GET" "me" "$DEVICE_A" "$ACCESS_A" "" ""
  assert_status "200"

  log "Token stability: invalid access token rejected"
  api_request "GET" "me" "$DEVICE_A" "invalid_token_value" "" ""
  assert_status "401"

  log "Token stability: invalid refresh token rejected"
  local bad_refresh_body
  bad_refresh_body="$(jq -nc --arg rt "deadbeef" '{refresh_token:$rt}')"
  api_request "POST" "refresh_session" "$DEVICE_A" "$ACCESS_A" "" "$bad_refresh_body"
  assert_status_one_of "400" "401"

  log "Logout/Login cycle: B can log in again from new device token"
  local login_body
  login_body="$(jq -nc --arg em "$USER_B_EMAIL" --arg pw "$PASSWORD" '{email:$em,password:$pw}')"
  api_request "POST" "login" "$DEVICE_B_LOGIN2" "" "" "$login_body"
  assert_status "200"
  ACCESS_B="$(json_get '.auth.access_token')"

  log "Smoke finished successfully."
  log "Created test users: ${USER_A_EMAIL}, ${USER_B_EMAIL}"
  log "Created test trips: private=${TRIP_PRIVATE_ID}, shared=${TRIP_SHARED_ID}"
}

main "$@"
