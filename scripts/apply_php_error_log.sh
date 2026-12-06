#!/usr/bin/env bash
# Moves the production PHP-FPM pool's error log out of the world-writable
# /var/log/fpm-php.www.log into /var/log/splyto-php/error.log (www-data:adm, 0640,
# in a www-data:adm 0750 directory), and installs ops/logrotate/splyto-php, which
# rotates it daily (14 days kept) and the staging pool's log weekly.
#
# Run on the VPS after the repository is pulled:
#   sudo bash /var/www/splyto/scripts/apply_php_error_log.sh            # show the plan
#   sudo bash /var/www/splyto/scripts/apply_php_error_log.sh --apply
#
# The old log's entries are copied into the new file first, so nothing is lost; the
# old file is then moved into the backup folder. The admin panel's Today page reads
# whatever log the pool is set to, so it follows the move. Only the pool's error_log
# line changes, followed by a graceful PHP-FPM reload (process_control_timeout lets
# running requests finish). Backups go to /etc/splyto-hardening-backups/<time>/. If
# php-fpm -t, the reload or a request through splyto.eu fails, the old pool file is
# put back. Safe to run again.
set -euo pipefail

REPO=/var/www/splyto
POOL=/etc/php/8.3/fpm/pool.d/www.conf
FPM_CONF=/etc/php/8.3/fpm/php-fpm.conf
OLD_LOG=/var/log/fpm-php.www.log
LOG_DIR=/var/log/splyto-php
LOG=$LOG_DIR/error.log
ROTATE_SRC=$REPO/ops/logrotate/splyto-php
ROTATE=/etc/logrotate.d/splyto-php
APPLY=0

for arg in "$@"; do
  case "$arg" in
    --apply) APPLY=1 ;;
    -h|--help) sed -n '2,18p' "$0"; exit 0 ;;
    *) echo "Unknown argument: $arg" >&2; exit 1 ;;
  esac
done
if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo." >&2
  exit 1
fi
if [[ ! -f "$ROTATE_SRC" ]]; then
  echo "Missing $ROTATE_SRC. Pull the repository first." >&2
  exit 1
fi

STAMP=$(date +%Y%m%d%H%M%S)
BACKUPS=/etc/splyto-hardening-backups/$STAMP
backup() {
  mkdir -p "$BACKUPS"
  chmod 0700 /etc/splyto-hardening-backups "$BACKUPS"
  cp -a "$1" "$BACKUPS/"
}
site_ok() {
  # The API answers 401 to an anonymous "me" request when the site works.
  local code
  code=$(curl -s -o /dev/null --max-time 15 -w '%{http_code}' "https://splyto.eu/api/api.php?action=me" || true)
  [[ "$code" == "401" ]]
}
echo "Mode: $([[ $APPLY -eq 1 ]] && echo APPLY || echo 'PLAN (nothing changes; add --apply)')"

# 1. Directory and file, owned by the pool user; the old entries come along.
echo "== log file: $LOG"
if [[ -f "$LOG" ]]; then
  echo "   exists: $(stat -c '%U:%G %a' "$LOG")"
else
  echo "   new, www-data:adm 0640$([[ -f "$OLD_LOG" ]] && echo ", with the entries of $OLD_LOG")"
fi
if [[ $APPLY -eq 1 ]]; then
  install -d -o www-data -g adm -m 0750 "$LOG_DIR"
  if [[ ! -f "$LOG" ]]; then
    if [[ -f "$OLD_LOG" ]]; then
      cat "$OLD_LOG" > "$LOG"
    else
      : > "$LOG"
    fi
  fi
  chown www-data:adm "$LOG"
  chmod 0640 "$LOG"
fi

# 2. The pool writes there.
echo "== pool: $POOL"
CURRENT=$(grep -E '^[[:space:]]*php_admin_value\[error_log\]' "$POOL" || true)
WANTED="php_admin_value[error_log] = $LOG"
if [[ "$CURRENT" == "$WANTED" ]]; then
  echo "   already: $WANTED"
else
  echo "   now: ${CURRENT:-(not set)}"
  echo "   new: $WANTED"
  if [[ $APPLY -eq 1 ]]; then
    backup "$POOL"
    if [[ -n "$CURRENT" ]]; then
      sed -i -E "s|^[[:space:]]*php_admin_value\[error_log\].*$|$WANTED|" "$POOL"
    else
      printf '\n%s\n' "$WANTED" >> "$POOL"
    fi
    if ! grep -Eq '^[[:space:]]*process_control_timeout[[:space:]]*=[[:space:]]*[1-9]' "$FPM_CONF"; then
      echo "   note: process_control_timeout is not set; the reload may cut running requests"
    fi
    if php-fpm8.3 -t 2>/dev/null && systemctl reload php8.3-fpm && sleep 2 && site_ok; then
      echo "   done"
    else
      cp -a "$BACKUPS/www.conf" "$POOL"
      php-fpm8.3 -t 2>/dev/null && systemctl reload php8.3-fpm
      echo "   FAILED: previous pool file restored" >&2
      exit 1
    fi
  fi
fi

# 3. The world-writable old file goes into the backup folder.
if [[ -f "$OLD_LOG" ]]; then
  echo "== old log: $OLD_LOG ($(stat -c '%U:%G %a' "$OLD_LOG")) moves to the backup folder"
  if [[ $APPLY -eq 1 ]]; then
    if grep -Eq "^[[:space:]]*php_admin_value\[error_log\][[:space:]]*=[[:space:]]*$OLD_LOG" "$POOL"; then
      echo "   kept: the pool still writes to it" >&2
    else
      mkdir -p "$BACKUPS"
      chmod 0700 /etc/splyto-hardening-backups "$BACKUPS"
      mv "$OLD_LOG" "$BACKUPS/"
      chmod 0600 "$BACKUPS/$(basename "$OLD_LOG")"
      echo "   done"
    fi
  fi
fi

# 4. Rotation.
echo "== logrotate: $ROTATE"
if [[ -f "$ROTATE" ]] && cmp -s "$ROTATE_SRC" "$ROTATE"; then
  echo "   already installed"
else
  echo "   install from $ROTATE_SRC"
  if [[ $APPLY -eq 1 ]]; then
    [[ -f "$ROTATE" ]] && backup "$ROTATE"
    install -o root -g root -m 0644 "$ROTATE_SRC" "$ROTATE"
    if logrotate --debug "$ROTATE" >/dev/null 2>&1; then
      echo "   done"
    else
      logrotate --debug "$ROTATE" 2>&1 | grep -i error | head -5 >&2 || true
      echo "   FAILED: logrotate rejects $ROTATE" >&2
      exit 1
    fi
  fi
fi
