#!/usr/bin/env bash
# Server hardening for the LOW items of the 2026-11-30 server audit.
#
# Run on the VPS after the repository is pulled:
#   sudo bash /var/www/splyto/scripts/harden_server_lows.sh            # show the plan
#   sudo bash /var/www/splyto/scripts/harden_server_lows.sh --apply    # apply every step
#   sudo bash /var/www/splyto/scripts/harden_server_lows.sh --apply tls php
#
# Steps (in this order when none are named):
#   tls       nginx accepts only TLS 1.2 and 1.3
#   php       PHP-FPM cannot run shell commands (exec, shell_exec, system, ...)
#   locks     cron lock files move from /tmp to /run/lock/splyto
#   updates   install pending security updates of rsyslog
#   ssh       no SSH TCP/agent forwarding; root's unused authorized_keys moved aside
#   firewall  ports 80/443 only from Cloudflare (ranges from cloudflare-origin-only.conf)
#   proc      PHP-FPM workers (production and staging pools) cannot see other users'
#             processes in /proc; needs a PHP-FPM restart (a few seconds of 502s)
#
# Every step backs up what it changes to /etc/splyto-hardening-backups/<time>/, checks
# the result (nginx -t, php-fpm -t, sshd -t, a request through splyto.eu) and puts the
# old state back if a check fails. Keep your current SSH session open until you have
# opened a new one after the ssh and firewall steps.
set -euo pipefail

REPO=/var/www/splyto
APPLY=0
STEPS=()
for arg in "$@"; do
  case "$arg" in
    --apply) APPLY=1 ;;
    tls|php|locks|updates|ssh|firewall|proc) STEPS+=("$arg") ;;
    -h|--help) sed -n '2,22p' "$0"; exit 0 ;;
    *) echo "Unknown argument: $arg" >&2; exit 1 ;;
  esac
done
if [[ ${#STEPS[@]} -eq 0 ]]; then
  STEPS=(tls php locks updates ssh firewall proc)
fi
if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo." >&2
  exit 1
fi

STAMP=$(date +%Y%m%d%H%M%S)
BACKUPS=/etc/splyto-hardening-backups/$STAMP
mode_label() { [[ $APPLY -eq 1 ]] && echo "APPLY" || echo "PLAN (nothing changes; add --apply)"; }
echo "Mode: $(mode_label)"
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

step_tls() {
  local conf=/etc/nginx/nginx.conf
  echo "== tls: $conf"
  if ! grep -Eq '^[[:space:]]*ssl_protocols[^;]*TLSv1(\.1)?([[:space:]]|;)' "$conf"; then
    echo "   already TLS 1.2/1.3 only"; return
  fi
  grep -En '^[[:space:]]*ssl_protocols' "$conf" | sed 's/^/   now: /'
  echo "   new: ssl_protocols TLSv1.2 TLSv1.3;"
  [[ $APPLY -eq 1 ]] || return 0
  backup "$conf"
  sed -i -E 's/^([[:space:]]*)ssl_protocols[^;]*;/\1ssl_protocols TLSv1.2 TLSv1.3;/' "$conf"
  if nginx -t 2>/dev/null && systemctl reload nginx && sleep 2 && site_ok; then
    echo "   done"
  else
    cp -a "$BACKUPS/nginx.conf" "$conf"; nginx -t && systemctl reload nginx
    echo "   FAILED: previous nginx.conf restored" >&2; return 1
  fi
}

step_php() {
  local ini=/etc/php/8.3/fpm/conf.d/98-splyto-hardening.ini
  local wanted="exec,shell_exec,system,passthru,proc_open,popen,pcntl_exec"
  echo "== php: $ini"
  # Keep whatever php.ini already disables (Ubuntu lists pcntl_* there), because the
  # last disable_functions line read wins.
  local current
  current=$(PHP_INI_SCAN_DIR=/etc/php/8.3/fpm/conf.d php -c /etc/php/8.3/fpm/php.ini \
    -r 'echo ini_get("disable_functions");' 2>/dev/null || true)
  local merged
  merged=$(printf '%s,%s' "$current" "$wanted" | tr ',' '\n' | sed 's/[[:space:]]//g' | sed '/^$/d' | sort -u | paste -sd, -)
  echo "   disable_functions = $merged"
  [[ $APPLY -eq 1 ]] || return 0
  [[ -f "$ini" ]] && backup "$ini"
  printf '; Splyto: the web app never runs shell commands (scripts use the CLI, not FPM).\ndisable_functions = %s\n' "$merged" > "$ini"
  chmod 0644 "$ini"
  if php-fpm8.3 -t 2>/dev/null && systemctl reload php8.3-fpm && sleep 2 && site_ok; then
    echo "   done"
  else
    if [[ -f "$BACKUPS/$(basename "$ini")" ]]; then cp -a "$BACKUPS/$(basename "$ini")" "$ini"; else rm -f "$ini"; fi
    systemctl reload php8.3-fpm
    echo "   FAILED: PHP-FPM setting removed again" >&2; return 1
  fi
}

step_locks() {
  echo "== locks: /tmp/splyto_* lock files in root's crontab and /etc/cron.d"
  local tmpfiles=/etc/tmpfiles.d/splyto-locks.conf
  local cronfiles=()
  local f
  for f in /etc/cron.d/*; do
    [[ -f "$f" ]] && grep -q '/tmp/splyto_' "$f" && cronfiles+=("$f")
  done
  local roottab
  roottab=$(crontab -l -u root 2>/dev/null || true)
  if [[ ${#cronfiles[@]} -eq 0 ]] && ! grep -q '/tmp/splyto_' <<<"$roottab"; then
    echo "   no /tmp/splyto_ locks found"; return
  fi
  grep -n '/tmp/splyto_' <<<"$roottab" | sed 's/^/   root crontab: /' || true
  for f in "${cronfiles[@]}"; do echo "   $f"; done
  echo "   new: /run/lock/splyto/splyto_* (root-only directory, recreated at boot by $tmpfiles)"
  [[ $APPLY -eq 1 ]] || return 0
  printf 'd /run/lock/splyto 0700 root root -\n' > "$tmpfiles"
  systemd-tmpfiles --create "$tmpfiles"
  if grep -q '/tmp/splyto_' <<<"$roottab"; then
    mkdir -p "$BACKUPS"; printf '%s\n' "$roottab" > "$BACKUPS/root.crontab"
    sed 's#/tmp/splyto_#/run/lock/splyto/splyto_#g' <<<"$roottab" | crontab -u root -
  fi
  for f in "${cronfiles[@]}"; do
    backup "$f"; sed -i 's#/tmp/splyto_#/run/lock/splyto/splyto_#g' "$f"
  done
  echo "   done"
}

step_updates() {
  echo "== updates: rsyslog (refreshes the package lists, changes nothing else in plan mode)"
  apt-get update -qq
  if apt list --upgradable 2>/dev/null | grep -q '^rsyslog/'; then
    apt list --upgradable 2>/dev/null | grep '^rsyslog/' | sed 's/^/   /'
    [[ $APPLY -eq 1 ]] || return 0
    DEBIAN_FRONTEND=noninteractive apt-get install -y --only-upgrade rsyslog
    echo "   done"
  else
    echo "   up to date"
  fi
}

step_ssh() {
  local src=$REPO/ops/ssh/99-splyto-hardening.conf
  local dst=/etc/ssh/sshd_config.d/99-splyto-hardening.conf
  echo "== ssh: $dst"
  if [[ -f "$dst" ]] && cmp -s "$src" "$dst"; then
    echo "   sshd settings already current"
  else
    diff -u "$dst" "$src" 2>/dev/null | sed 's/^/   /' || true
    if [[ $APPLY -eq 1 ]]; then
      [[ -f "$dst" ]] && backup "$dst"
      install -o root -g root -m 0644 "$src" "$dst"
      if sshd -t && systemctl reload ssh; then
        echo "   sshd reloaded; open a NEW session now to check before closing this one"
      else
        if [[ -f "$BACKUPS/$(basename "$dst")" ]]; then cp -a "$BACKUPS/$(basename "$dst")" "$dst"; else rm -f "$dst"; fi
        sshd -t && systemctl reload ssh
        echo "   FAILED: previous sshd settings restored" >&2; return 1
      fi
    fi
  fi
  if [[ -s /root/.ssh/authorized_keys ]]; then
    echo "   /root/.ssh/authorized_keys has keys, but root login is off: move it aside"
    if [[ $APPLY -eq 1 ]]; then
      mkdir -p "$BACKUPS"; chmod 0700 "$BACKUPS"
      mv /root/.ssh/authorized_keys "$BACKUPS/root-authorized_keys"
      echo "   moved to $BACKUPS/root-authorized_keys"
    fi
  else
    echo "   /root/.ssh/authorized_keys: none"
  fi
}

step_firewall() {
  local ranges_file=$REPO/ops/nginx/cloudflare-origin-only.conf
  echo "== firewall: ports 80/443 only from Cloudflare"
  mapfile -t ranges < <(sed -nE 's/^allow[[:space:]]+([0-9a-fA-F:.\/]+);.*/\1/p' "$ranges_file")
  if [[ ${#ranges[@]} -lt 10 ]]; then
    echo "   FAILED: could not read the Cloudflare ranges from $ranges_file" >&2; return 1
  fi
  echo "   ${#ranges[@]} Cloudflare ranges from $ranges_file"
  ufw status | grep -E '(^| )(80|443)(/tcp)?( |$)|Nginx' | sed 's/^/   now: /' || true
  if ls /etc/letsencrypt/renewal/*.conf >/dev/null 2>&1; then
    echo "   note: Let's Encrypt renewals found; HTTP challenges must come through Cloudflare"
  fi
  [[ $APPLY -eq 1 ]] || return 0
  mkdir -p "$BACKUPS"; chmod 0700 "$BACKUPS"
  ufw status numbered > "$BACKUPS/ufw-status-before.txt"
  local r
  for r in "${ranges[@]}"; do
    ufw allow proto tcp from "$r" to any port 80,443 comment 'Cloudflare' >/dev/null
  done
  local rule
  for rule in '80/tcp' '443/tcp' '80' '443' 'Nginx Full' 'Nginx HTTP' 'Nginx HTTPS' '80,443/tcp'; do
    ufw delete allow "$rule" >/dev/null 2>&1 || true
  done
  sleep 2
  if site_ok; then
    echo "   done; the site still answers through Cloudflare"
  else
    ufw allow 80/tcp >/dev/null; ufw allow 443/tcp >/dev/null
    echo "   FAILED: the site did not answer; ports 80/443 opened to everyone again" >&2; return 1
  fi
}

# Without this, code in the staging PHP pool could read the command lines of root's
# jobs from /proc (healthcheck URLs, arguments). ProtectProc applies to this service
# only; a global hidepid mount would also hide processes from systemd-logind and polkit.
fpm_proc_hidden() {
  local pid
  pid=$(cat /run/php/php8.3-fpm.pid 2>/dev/null) || return 1
  grep -Eq ' /proc .*hidepid=(invisible|2)' "/proc/$pid/mountinfo"
}

step_proc() {
  local dir=/etc/systemd/system/php8.3-fpm.service.d
  local conf=$dir/splyto-protect-proc.conf
  echo "== proc: $conf"
  if [[ -f "$conf" ]] && fpm_proc_hidden; then
    echo "   already in place"; return
  fi
  echo "   new: [Service] ProtectProc=invisible, then systemctl restart php8.3-fpm"
  [[ $APPLY -eq 1 ]] || return 0
  [[ -f "$conf" ]] && backup "$conf"
  install -d -o root -g root -m 0755 "$dir"
  printf '# Splyto: PHP workers cannot see processes of other users.\n[Service]\nProtectProc=invisible\n' > "$conf"
  chmod 0644 "$conf"
  systemctl daemon-reload
  if php-fpm8.3 -t 2>/dev/null && systemctl restart php8.3-fpm && sleep 3 && site_ok && fpm_proc_hidden; then
    echo "   done"
  else
    if [[ -f "$BACKUPS/$(basename "$conf")" ]]; then cp -a "$BACKUPS/$(basename "$conf")" "$conf"; else rm -f "$conf"; fi
    systemctl daemon-reload; systemctl restart php8.3-fpm
    echo "   FAILED: previous PHP-FPM service settings restored" >&2; return 1
  fi
}

FAILED=0
for step in "${STEPS[@]}"; do
  "step_$step" || FAILED=1
done
if [[ $APPLY -eq 1 && -d "$BACKUPS" ]]; then
  echo "Backups: $BACKUPS"
fi
exit $FAILED
