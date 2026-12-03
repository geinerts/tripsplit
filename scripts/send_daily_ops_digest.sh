#!/usr/bin/env bash
# Daily Telegram digest in Latvian (root cron, 09:30 UTC). Measures what needs the
# system's own tools here, and ops_digest_message.py builds the message: a verdict on
# the first line, the state below, and "Jārīkojas" with what to do when anything is off.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$ROOT_DIR"

source "$SCRIPT_DIR/ops_common.sh"

ENV_FILE="$(resolve_trip_env_file || true)"
if [[ -z "${ENV_FILE:-}" ]]; then
  echo "send_daily_ops_digest: .env not found" >&2
  exit 1
fi

MODE="${1:-send}"
if [[ "$MODE" != "send" && "$MODE" != "--print" ]]; then
  echo "Usage: scripts/send_daily_ops_digest.sh [send|--print]" >&2
  exit 1
fi

BASE_URL="$(env_value "$ENV_FILE" "TRIP_PUBLIC_BASE_URL")"
BASE_URL="${BASE_URL:-https://splyto.eu}"
BASE_URL="${BASE_URL%/}"
DB_NAME="$(env_value "$ENV_FILE" "TRIP_DB_NAME")"
DB_USER="$(env_value "$ENV_FILE" "TRIP_DB_USER")"
DB_PASS="$(env_value "$ENV_FILE" "TRIP_DB_PASS")"
DB_HOST="$(env_value "$ENV_FILE" "TRIP_DB_HOST")"
DB_HOST="${DB_HOST:-localhost}"

values=()

check_status_code() {
  curl -sS --max-time 12 -o /dev/null -w '%{http_code}' "$1" 2>/dev/null || printf '000'
}
values+=(--value "api_unknown=$(check_status_code "$BASE_URL/api/api.php?action=unknown")")
values+=(--value "api_me=$(check_status_code "$BASE_URL/api/api.php?action=me")")

db_query() {
  mysql_with_password "$DB_HOST" "$DB_USER" "$DB_PASS" -N -B "$DB_NAME" -e "$1" 2>/dev/null || true
}
if [[ "$DB_NAME" =~ ^[A-Za-z0-9_]+$ && -n "$DB_USER" ]]; then
  push_row="$(db_query "SELECT COALESCE(SUM(status='pending'),0), COALESCE(SUM(status='failed' AND updated_at >= UTC_TIMESTAMP() - INTERVAL 30 MINUTE),0), COALESCE(MAX(CASE WHEN status='pending' THEN TIMESTAMPDIFF(MINUTE, created_at, UTC_TIMESTAMP()) END),0) FROM trip_push_queue")"
  if [[ -n "$push_row" ]]; then
    read -r pending failed oldest <<<"$push_row"
    values+=(--value "push_pending=$(int_or_default "$pending" 0)" --value "push_failed=$(int_or_default "$failed" 0)" --value "push_oldest=$(int_or_default "$oldest" 0)")
  fi
  ai_row="$(db_query "SELECT COUNT(*), COALESCE(SUM(status='failed'),0), COALESCE(SUM(COALESCE(cost_microusd, reserved_microusd)),0) FROM trip_ai_scans WHERE created_at >= UTC_TIMESTAMP() - INTERVAL 24 HOUR")"
  if [[ -n "$ai_row" ]]; then
    read -r scans ai_failed ai_cost <<<"$ai_row"
    values+=(--value "ai_scans=$(int_or_default "$scans" 0)" --value "ai_failed=$(int_or_default "$ai_failed" 0)" --value "ai_cost_microusd=$(int_or_default "$ai_cost" 0)")
  fi
fi

down=()
for svc in nginx mysql php8.3-fpm fail2ban; do
  if ! systemctl is-active --quiet "$svc" 2>/dev/null; then
    down+=("$svc")
  fi
done
values+=(--value "services_down=$(IFS=,; printf '%s' "${down[*]}")")

# Each pending update goes to the message builder as its apt line, so the digest can say
# in plain words what would be updated (MySQL, PHP, kernel...) and whether it is a
# security fix. The empty --update= keeps "no updates" distinct from "not measured".
updates=(--update=)
while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  updates+=("--update=${line}")
done < <(apt list --upgradable 2>/dev/null | tail -n +2)
values+=(--value "reboot_required=$([[ -f /var/run/reboot-required ]] && echo yes || echo no)")

# The automation that refreshes apt lists and installs security updates must itself be
# alive, or "no updates" above would be stale.
apt_failed=()
for unit in apt-daily.service apt-daily-upgrade.service; do
  if systemctl is-failed --quiet "$unit" 2>/dev/null; then
    apt_failed+=("$unit")
  fi
done
apt_timers_down=()
for unit in apt-daily.timer apt-daily-upgrade.timer; do
  if ! systemctl is-active --quiet "$unit" 2>/dev/null; then
    apt_timers_down+=("$unit")
  fi
done
values+=(--value "apt_failed=$(IFS=,; printf '%s' "${apt_failed[*]}")")
values+=(--value "apt_timers_down=$(IFS=,; printf '%s' "${apt_timers_down[*]}")")

ssh_failures="$(journalctl -u ssh --since '24 hours ago' --no-pager 2>/dev/null \
  | grep -c -E 'Invalid user|Failed password|authenticating user' || true)"
values+=(--value "ssh_failures=$(int_or_default "$ssh_failures" 0)")

MESSAGE="$(python3 "$SCRIPT_DIR/ops_digest_message.py" "${values[@]}" "${updates[@]}")"

if [[ "$MODE" == "--print" ]]; then
  printf '%s\n' "$MESSAGE"
  exit 0
fi
send_alert_now "$MESSAGE" "$ENV_FILE"
echo "[SPLYTO][DAILY_DIGEST][OK] sent"
