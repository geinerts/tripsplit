#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$ROOT_DIR"

source "$SCRIPT_DIR/ops_common.sh"

ENV_FILE="$(resolve_trip_env_file || true)"
if [[ -z "$ENV_FILE" ]]; then
  echo "Could not find .env or api/.env" >&2
  exit 1
fi

DB_NAME="$(env_value "$ENV_FILE" "TRIP_DB_NAME")"
DB_USER="$(env_value "$ENV_FILE" "TRIP_DB_USER")"
DB_PASS="$(env_value "$ENV_FILE" "TRIP_DB_PASS")"
DB_HOST="$(env_value "$ENV_FILE" "TRIP_DB_HOST")"
if [[ -z "$DB_HOST" ]]; then
  DB_HOST="localhost"
fi

PENDING_WARN="$(env_value "$ENV_FILE" "TRIP_PUSH_MONITOR_PENDING_WARN")"
FAILED_WARN="$(env_value "$ENV_FILE" "TRIP_PUSH_MONITOR_FAILED_WARN")"
STALE_WARN_MIN="$(env_value "$ENV_FILE" "TRIP_PUSH_MONITOR_STALE_MIN")"
FAILED_WINDOW_MIN="$(env_value "$ENV_FILE" "TRIP_PUSH_MONITOR_FAILED_WINDOW_MIN")"
ALERT_COOLDOWN_SEC="$(env_value "$ENV_FILE" "TRIP_PUSH_MONITOR_ALERT_COOLDOWN_SEC")"

PENDING_WARN="$(int_or_default "$PENDING_WARN" 20)"
FAILED_WARN="$(int_or_default "$FAILED_WARN" 5)"
STALE_WARN_MIN="$(int_or_default "$STALE_WARN_MIN" 10)"
FAILED_WINDOW_MIN="$(int_or_default "$FAILED_WINDOW_MIN" 30)"
ALERT_COOLDOWN_SEC="$(int_or_default "$ALERT_COOLDOWN_SEC" 900)"

read -r pending_count failed_recent_count oldest_pending_min <<<"$(mysql_with_password "$DB_HOST" "$DB_USER" "$DB_PASS" -N -B "$DB_NAME" -e "
SELECT
  SUM(status='pending') AS pending_count,
  SUM(status='failed' AND updated_at >= UTC_TIMESTAMP() - INTERVAL ${FAILED_WINDOW_MIN} MINUTE) AS failed_recent_count,
  COALESCE(MAX(CASE WHEN status='pending' THEN TIMESTAMPDIFF(MINUTE, created_at, UTC_TIMESTAMP()) ELSE NULL END), 0) AS oldest_pending_min
FROM trip_push_queue;
")"

pending_count="$(int_or_default "$pending_count" 0)"
failed_recent_count="$(int_or_default "$failed_recent_count" 0)"
oldest_pending_min="$(int_or_default "$oldest_pending_min" 0)"

echo "[SPLYTO][PUSH_QUEUE] pending=${pending_count} failed_recent_${FAILED_WINDOW_MIN}m=${failed_recent_count} oldest_pending_min=${oldest_pending_min}"

if (( pending_count >= PENDING_WARN || failed_recent_count >= FAILED_WARN || oldest_pending_min >= STALE_WARN_MIN )); then
  details="Gaida: ${pending_count} (robeža ${PENDING_WARN})
Neizdevās pēdējās ${FAILED_WINDOW_MIN} min: ${failed_recent_count} (robeža ${FAILED_WARN})
Vecākais gaida: ${oldest_pending_min} min (robeža ${STALE_WARN_MIN})"
  echo "[SPLYTO][PUSH_QUEUE][WARN] pending=${pending_count} failed=${failed_recent_count} oldest=${oldest_pending_min}" >&2
  ops_alert "push_queue" "Push paziņojumi kavējas" "$details" \
    "sudo journalctl -u splyto-push-delivery -n 50; ja daudz kļūdu, pārbaudi APNs/FCM atslēgas /etc/splyto/keys" \
    "$ENV_FILE" "$ALERT_COOLDOWN_SEC"
  exit 2
fi

ops_resolved "push_queue" "Push paziņojumi" "$ENV_FILE"
exit 0
