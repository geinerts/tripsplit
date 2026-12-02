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

# Telegram messages are in Latvian and short enough to read on a phone: a title line,
# what is wrong, since when, and what to do. The bot token goes to curl on stdin, never
# on the command line, so it does not show up in the process list.
send_alert_now() {
  local message="$1"
  local env_file="$2"
  local tg_token tg_chat_id

  tg_token="$(env_value "$env_file" "TRIP_ALERT_TELEGRAM_BOT_TOKEN")"
  tg_chat_id="$(env_value "$env_file" "TRIP_ALERT_TELEGRAM_CHAT_ID")"
  if [[ -z "$tg_token" || -z "$tg_chat_id" ]]; then
    echo "send_alert_now: Telegram is not configured" >&2
    return 0
  fi
  printf 'url = "https://api.telegram.org/bot%s/sendMessage"\n' "$tg_token" \
    | curl -fsS --max-time 12 -K - -X POST \
        --data-urlencode "chat_id=${tg_chat_id}" \
        --data-urlencode "text=${message}" >/dev/null || true
  return 0
}

# Pings a secret URL (a healthcheck ping, for example) without putting it on the
# command line: the URL goes to curl on stdin, so other local users cannot read it
# from the process list. Backslashes and double quotes are escaped for curl's config
# syntax. Never fails the caller.
curl_secret_url() {
  local url="$1"
  shift
  [[ -n "$url" ]] || return 0
  url="${url//\\/\\\\}"
  url="${url//\"/\\\"}"
  printf 'url = "%s"\n' "$url" | curl -K - "$@" || true
  return 0
}

# Root-only state for alert cooldowns and open incidents. Not /tmp: anyone on the
# host could create these names there and silence the alerts.
ops_alert_state_dir() {
  local dir="${TRIP_OPS_ALERT_STATE_DIR:-/var/lib/splyto-ops/alerts}"
  mkdir -p "$dir" 2>/dev/null || true
  chmod 0700 "$dir" 2>/dev/null || true
  printf '%s' "$dir"
}

# Duration in Latvian: "2 d 3 h", "3 h 5 min", "12 min", "mazāk par 1 min".
format_duration_lv() {
  local total="${1:-0}"
  [[ "$total" =~ ^[0-9]+$ ]] || total=0
  local days=$((total / 86400)) hours=$(((total % 86400) / 3600)) minutes=$(((total % 3600) / 60))
  if (( days > 0 )); then
    printf '%s d %s h' "$days" "$hours"
  elif (( hours > 0 )); then
    printf '%s h %s min' "$hours" "$minutes"
  elif (( minutes > 0 )); then
    printf '%s min' "$minutes"
  else
    printf 'mazāk par 1 min'
  fi
}

# Opens or repeats an incident: "⚠️ SPLYTO · <title>", the details, since when, and
# what to do. Repeats at most once per cooldown while the problem lasts.
ops_alert() {
  local key="$1" title="$2" details="$3" action="$4" env_file="$5" cooldown="${6:-900}"
  [[ "$key" =~ ^[a-z0-9_]{1,64}$ ]] || return 0
  local dir now first last since message
  dir="$(ops_alert_state_dir)"
  now="$(date +%s)"
  if [[ ! -f "$dir/$key.open" ]]; then
    printf '%s' "$now" > "$dir/$key.open"
  fi
  first="$(cat "$dir/$key.open" 2>/dev/null || printf '%s' "$now")"
  [[ "$first" =~ ^[0-9]+$ ]] || first="$now"
  last="$(cat "$dir/$key.sent" 2>/dev/null || printf '0')"
  [[ "$last" =~ ^[0-9]+$ ]] || last=0
  if (( now - last < cooldown )); then
    return 0
  fi
  printf '%s' "$now" > "$dir/$key.sent"
  since="$(date -u -d "@$first" +'%d.%m. %H:%M UTC' 2>/dev/null || printf '?')"
  message="⚠️ SPLYTO · ${title}"
  if [[ -n "$details" ]]; then
    message="${message}
${details}"
  fi
  message="${message}
Kopš: ${since} (ilgst $(format_duration_lv $((now - first))))"
  if [[ -n "$action" ]]; then
    message="${message}
Ko darīt: ${action}"
  fi
  send_alert_now "$message" "$env_file"
}

# Closes an open incident with "✅ SPLYTO · <title> — atrisināts". Silent when none is open.
ops_resolved() {
  local key="$1" title="$2" env_file="$3"
  [[ "$key" =~ ^[a-z0-9_]{1,64}$ ]] || return 0
  local dir first now
  dir="$(ops_alert_state_dir)"
  [[ -f "$dir/$key.open" ]] || return 0
  first="$(cat "$dir/$key.open" 2>/dev/null || printf '0')"
  rm -f "$dir/$key.open" "$dir/$key.sent"
  now="$(date +%s)"
  [[ "$first" =~ ^[0-9]+$ && "$first" -gt 0 ]] || first="$now"
  send_alert_now "✅ SPLYTO · ${title} — atrisināts
Ilga: $(format_duration_lv $((now - first)))" "$env_file"
}

# MySQL client with the password in a defaults file on a pipe, not on the command line.
mysql_with_password() {
  local host="$1" user="$2" password="$3"
  shift 3
  mysql --defaults-extra-file=<(printf '[client]\npassword="%s"\n' "${password//\"/\\\"}") \
    -h"$host" -u"$user" "$@"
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
