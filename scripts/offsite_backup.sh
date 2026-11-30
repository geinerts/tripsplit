#!/usr/bin/env bash
# Off-site copy of the nightly backups, encrypted with restic, to the Hetzner Storage
# Box in another location (docs/operations/offsite-backup.md). Runs as root after
# backup_vps.sh. Copies the local backup sets (database dumps, app state, checksums)
# and /etc/splyto (environment and keys), keeps a thinned history, and checks a sample
# of the stored data every Sunday.
set -euo pipefail
umask 077

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$ROOT_DIR"

source "$SCRIPT_DIR/ops_common.sh"

if [[ "$(id -u)" -ne 0 ]]; then
  echo "offsite_backup: run as root" >&2
  exit 1
fi

ENV_FILE="$(resolve_trip_env_file || true)"
if [[ -z "$ENV_FILE" ]]; then
  echo "offsite_backup: .env not found" >&2
  exit 1
fi

REPOSITORY="$(env_value "$ENV_FILE" "TRIP_OFFSITE_RESTIC_REPOSITORY")"
PASSWORD_FILE="$(env_value "$ENV_FILE" "TRIP_OFFSITE_RESTIC_PASSWORD_FILE")"
BACKUP_ROOT="$(env_value "$ENV_FILE" "TRIP_BACKUP_ROOT_DIR")"
ALERT_COOLDOWN_SEC="$(env_value "$ENV_FILE" "TRIP_BACKUP_ALERT_COOLDOWN_SEC")"
REPOSITORY="${REPOSITORY:-sftp:splyto-storagebox:restic}"
PASSWORD_FILE="${PASSWORD_FILE:-/etc/splyto/restic.pass}"
BACKUP_ROOT="${BACKUP_ROOT:-/var/backups/splyto}"
ALERT_COOLDOWN_SEC="${ALERT_COOLDOWN_SEC:-3600}"
TIMESTAMP="$(date -u +%Y%m%d_%H%M%S)"

on_error() {
  local line="$1"
  echo "[SPLYTO][OFFSITE_BACKUP][FAIL] line=${line} ts=${TIMESTAMP}" >&2
  ops_alert "offsite_backup" "Off-site backups neizdevās" "Kopija uz Storage Box neizdevās (offsite_backup.sh, rinda ${line})." \
    "skaties /var/log/splyto_offsite_backup.log; bieži iemesls ir savienojums ar Storage Box (ssh splyto-storagebox)" \
    "$ENV_FILE" "$ALERT_COOLDOWN_SEC"
  write_ops_status offsite_backup false || true
}
trap 'on_error $LINENO' ERR

command -v restic >/dev/null
[[ -r "$PASSWORD_FILE" ]]
export RESTIC_REPOSITORY="$REPOSITORY"
export RESTIC_PASSWORD_FILE="$PASSWORD_FILE"

paths=()
for p in "$BACKUP_ROOT/db" "$BACKUP_ROOT/app_state" "$BACKUP_ROOT/meta" /etc/splyto; do
  if [[ -e "$p" ]]; then
    paths+=("$p")
  fi
done
(( ${#paths[@]} > 0 ))

summary="$(restic backup --quiet --json --tag nightly "${paths[@]}" | tail -n 1)"
added="$(printf '%s' "$summary" | python3 -c 'import json,sys
try:
    print(int(json.loads(sys.stdin.read()).get("data_added", 0)))
except Exception:
    print(0)')"

# History kept off-site: 14 daily, 8 weekly and 12 monthly snapshots.
restic forget --quiet --tag nightly --keep-daily 14 --keep-weekly 8 --keep-monthly 12 --prune

# Every Sunday, read back a sample of the stored data.
if [[ "$(date -u +%u)" == "7" ]]; then
  restic check --quiet --read-data-subset=5%
fi

snapshots="$(restic snapshots --quiet --json --tag nightly | python3 -c 'import json,sys
print(len(json.load(sys.stdin)))')"
write_ops_status offsite_backup true "{\"added_bytes\":${added},\"snapshots\":${snapshots}}" || true
ops_resolved "offsite_backup" "Off-site backups" "$ENV_FILE"
echo "[SPLYTO][OFFSITE_BACKUP][OK] added_bytes=${added} snapshots=${snapshots} ts=${TIMESTAMP}"
