#!/usr/bin/env bash
set -euo pipefail

resolve_trip_env_file() {
  if [[ -n "${TRIP_ENV_FILE:-}" && -f "${TRIP_ENV_FILE}" ]]; then
    printf '%s\n' "${TRIP_ENV_FILE}"
    return 0
  fi
  if [[ -f "/etc/splyto/splyto.env" ]]; then
    printf '%s\n' "/etc/splyto/splyto.env"
    return 0
  fi
  if [[ -f ".env" ]]; then
    printf '%s\n' ".env"
    return 0
  fi
  if [[ -f "api/.env" ]]; then
    printf '%s\n' "api/.env"
    return 0
  fi
  return 1
}

env_value() {
  local env_file="$1"
  local key="$2"
  local value
  value="$(grep -E "^${key}=" "$env_file" | tail -1 | cut -d= -f2- || true)"
  printf '%s' "$value"
}

json_escape() {
  local input="$1"
  input="${input//\\/\\\\}"
  input="${input//\"/\\\"}"
  input="${input//$'\n'/\\n}"
  input="${input//$'\r'/\\r}"
  input="${input//$'\t'/\\t}"
  printf '%s' "$input"
}

format_duration() {
  local total_seconds="${1:-0}"
  local days hours minutes seconds

  if ! [[ "$total_seconds" =~ ^[0-9]+$ ]]; then
    total_seconds=0
  fi

  days=$((total_seconds / 86400))
  hours=$(((total_seconds % 86400) / 3600))
  minutes=$(((total_seconds % 3600) / 60))
  seconds=$((total_seconds % 60))

  if (( days > 0 )); then
    printf '%sd %sh %sm' "$days" "$hours" "$minutes"
  elif (( hours > 0 )); then
    printf '%sh %sm' "$hours" "$minutes"
  elif (( minutes > 0 )); then
    printf '%sm %ss' "$minutes" "$seconds"
  else
    printf '%ss' "$seconds"
  fi
}

int_or_default() {
  local value="${1:-}"
  local fallback="${2:-0}"

  if [[ "$value" =~ ^[0-9]+$ ]]; then
    printf '%s' "$value"
  else
    printf '%s' "$fallback"
  fi
}

send_alert_now() {
  local message="$1"
  local env_file="$2"
  local escaped
  local webhook_url
  local tg_token
  local tg_chat_id

  webhook_url="$(env_value "$env_file" "TRIP_ALERT_WEBHOOK_URL")"
  tg_token="$(env_value "$env_file" "TRIP_ALERT_TELEGRAM_BOT_TOKEN")"
  tg_chat_id="$(env_value "$env_file" "TRIP_ALERT_TELEGRAM_CHAT_ID")"

  # Telegram-first mode: if Telegram is configured, send only to Telegram.
  if [[ -n "$tg_token" && -n "$tg_chat_id" ]]; then
    curl -fsS --max-time 12 \
      -X POST \
      "https://api.telegram.org/bot${tg_token}/sendMessage" \
      --data-urlencode "chat_id=${tg_chat_id}" \
      --data-urlencode "text=${message}" >/dev/null || true
    return 0
  fi

  # Fallback for legacy setup (webhook).
  if [[ -n "$webhook_url" ]]; then
    escaped="$(json_escape "$message")"
    curl -fsS --max-time 12 \
      -H "Content-Type: application/json" \
      -d "{\"text\":\"$escaped\",\"content\":\"$escaped\"}" \
      "$webhook_url" >/dev/null || true
  fi
}

send_alert_with_cooldown() {
  local key="$1"
  local message="$2"
  local env_file="$3"
  local cooldown_seconds="${4:-900}"
  local state_file="/tmp/splyto_alert_${key}.stamp"
  local now epoch_last delta

  now="$(date +%s)"
  if [[ -f "$state_file" ]]; then
    epoch_last="$(cat "$state_file" 2>/dev/null || printf '0')"
    if [[ "$epoch_last" =~ ^[0-9]+$ ]]; then
      delta=$((now - epoch_last))
      if (( delta < cooldown_seconds )); then
        return 0
      fi
    fi
  fi

  printf '%s' "$now" > "$state_file"
  send_alert_now "$message" "$env_file"
}

alert_health_state_file() {
  local key="$1"
  printf '/tmp/splyto_alert_%s.unhealthy' "$key"
}

mark_alert_unhealthy() {
  local key="$1"
  local state_file
  state_file="$(alert_health_state_file "$key")"

  if [[ ! -f "$state_file" ]]; then
    date +%s > "$state_file"
  fi
}

send_recovery_alert_if_needed() {
  local key="$1"
  local message="$2"
  local env_file="$3"
  local state_file first_seen now duration pretty_duration

  state_file="$(alert_health_state_file "$key")"
  if [[ ! -f "$state_file" ]]; then
    return 0
  fi

  first_seen="$(cat "$state_file" 2>/dev/null || printf '0')"
  rm -f "$state_file"

  if [[ "$first_seen" =~ ^[0-9]+$ && "$first_seen" -gt 0 ]]; then
    now="$(date +%s)"
    duration=$((now - first_seen))
    pretty_duration="$(format_duration "$duration")"
    message="${message}
- Incident duration: ${pretty_duration}"
  fi

  send_alert_now "$message" "$env_file"
}

# Heartbeat for the admin panel's System page. Only times, counts and an ok flag.
# Never fails the calling script.
#
# The status directory belongs to www-data. Root must never create, chmod, chown or
# write paths inside it: www-data could swap a path for a symlink and make root act on
# any file. So when this runs as root, the write itself runs as www-data.
write_ops_status() {
  local job="$1" ok="$2" details="${3:-}"
  local dir="${TRIP_OPS_STATUS_DIR:-/var/lib/splyto/status}"
  [[ "$job" =~ ^[a-z_]{1,64}$ ]] || return 0
  [[ "$ok" == "true" || "$ok" == "false" ]] || return 0
  [[ -n "$details" ]] || details='{}'
  [[ "$details" =~ ^\{[a-z_0-9\":,]*\}$ ]] || details='{}'
  local at
  at="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  if [[ "$(id -u)" -eq 0 ]]; then
    command -v runuser >/dev/null 2>&1 || return 0
    runuser -u www-data -- bash -c "$(declare -f _write_ops_status_file); _write_ops_status_file \"\$@\"" \
      _ "$dir" "$job" "$ok" "$at" "$details" 2>/dev/null || true
    return 0
  fi
  _write_ops_status_file "$dir" "$job" "$ok" "$at" "$details" || true
  return 0
}

# Writes one heartbeat file as the current user (www-data when called from root).
_write_ops_status_file() {
  local dir="$1" job="$2" ok="$3" at="$4" details="$5"
  umask 027
  mkdir -p "$dir" 2>/dev/null || return 0
  local tmp
  tmp="$(mktemp "$dir/.${job}.XXXXXX" 2>/dev/null)" || return 0
  printf '{"job":"%s","ok":%s,"at":"%s","details":%s}\n' \
    "$job" "$ok" "$at" "$details" > "$tmp" 2>/dev/null || { rm -f "$tmp"; return 0; }
  chmod 0640 "$tmp" 2>/dev/null || true
  mv -f "$tmp" "$dir/$job.json" 2>/dev/null || rm -f "$tmp"
  return 0
}
