#!/usr/bin/env bash
# One-time setup of staging.splyto.eu on the production VPS: its own system user,
# checkout, database, secrets, PHP pool, nginx site and Let's Encrypt certificate.
# Plan: docs/operations/staging.md in the owner's local checkout (docs/operations is not published).
#
# Before running: in Cloudflare add DNS record A `staging` -> this server, proxied.
# Run on the VPS after the production checkout has this file:
#   sudo bash /var/www/splyto/scripts/setup_staging.sh
# Start the staging database again from production's current structure (deletes all
# staging accounts and data, nothing else):
#   sudo bash /var/www/splyto/scripts/setup_staging.sh --rebuild-db
#
# Production is never read or changed, except that php8.3-fpm and nginx are
# reloaded (graceful; running requests finish). Setup stops if the staging user can
# read production secrets, uploads or logs. Staging sends no email or push, and has
# receipt AI and Apple/Google sign-in off.
# Generated passwords are written only to root/staging-owned files, never printed.
# Safe to run again: existing user, checkout, database, secrets and certificate are kept.
set -euo pipefail

REBUILD_DB=0
case "${1:-}" in
  '') ;;
  --rebuild-db) REBUILD_DB=1 ;;
  *) echo "Usage: setup_staging.sh [--rebuild-db]" >&2; exit 2 ;;
esac

HOST=staging.splyto.eu
USER_NAME=splyto-staging
REPO_URL=https://github.com/geinerts/tripsplit.git
APP_DIR=/var/www/splyto-staging
ETC_DIR=/etc/splyto-staging
ENV_FILE=$ETC_DIR/staging.env
MIGRATOR_CNF=$ETC_DIR/migrations.cnf
STATE_DIR=/var/lib/splyto-staging
DB_NAME=splyto_staging
DB_USER=splyto_staging
DB_MIGRATOR=splyto_staging_migrator
PROD_DIR=/var/www/splyto
POOL_SRC=$PROD_DIR/ops/php-fpm/splyto-staging.conf
POOL_DST=/etc/php/8.3/fpm/pool.d/splyto-staging.conf
SITE_SRC=$PROD_DIR/ops/nginx/staging.splyto.eu.conf
SITE_DST=/etc/nginx/sites-enabled/staging.splyto.eu
NGINX_BACKUPS=/etc/nginx/staging-backups

say() { printf '\n== %s\n' "$*"; }
fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
# HTTP status through Cloudflare; retried, because the first request right after an
# nginx reload can fail. Prints 000 instead of stopping the script on a network error.
status() { curl -s -o /dev/null -w '%{http_code}' --retry 5 --retry-all-errors --retry-delay 2 "$1" || true; }
# Commands as the staging user run in a throwaway systemd unit: they cannot see other
# users' processes (and so not the command lines of root's jobs), and anything they
# leave running in the background is killed when the command ends. A branch's
# migration script is staging code too, and must not be able to stay behind.
as_staging() {
  systemd-run --quiet --wait --pipe --collect \
    -p User="$USER_NAME" -p ProtectProc=invisible -p NoNewPrivileges=yes \
    -p WorkingDirectory="$STATE_DIR" \
    /usr/bin/env -i HOME="$STATE_DIR" PATH=/usr/bin:/bin "$@"
}
# Root never creates, chowns or chmods a path the staging user could replace with a
# symlink: that would hand it whatever the link points to (the production checkout,
# /etc). Root only touches $STATE_DIR, $APP_DIR and $ETC_DIR, whose parents are
# root-owned and checked below; everything inside them is done as the staging user.
no_symlink() {
  local path
  for path in "$@"; do
    if [[ -L $path ]]; then
      fail "$path is a symlink. Nothing was changed there; check it for tampering before running again."
    fi
  done
  return 0
}
# Production files the staging user must not read or list: secrets, user uploads,
# receipt originals and logs. A directory counts as reachable if staging can list it
# (r) or open files in it by name (x).
staging_reaches() {
  local path="$1"
  [[ -e $path || -L $path ]] || return 1
  if [[ -d $path ]]; then
    as_staging test -r "$path" || as_staging test -x "$path"
  else
    as_staging test -r "$path"
  fi
}
check_production_isolation() {
  local path reachable=()
  shopt -s nullglob
  for path in /etc/splyto/splyto.env /etc/splyto/keys \
      "$PROD_DIR/uploads" "$PROD_DIR/logs" /var/lib/splyto/image-originals \
      /var/log/splyto*.log /var/log/splyto*.log.*; do
    if staging_reaches "$path"; then
      reachable+=("$path")
    fi
  done
  shopt -u nullglob
  if (( ${#reachable[@]} > 0 )); then
    fail "$USER_NAME can read or list production files: ${reachable[*]}. Remove access for others (chmod o-rwx) and check ACLs (getfacl) before running again."
  fi
  echo "$USER_NAME cannot read production secrets, uploads or logs."
}

[[ $EUID -eq 0 ]] || fail "Run with sudo."
[[ -f $POOL_SRC && -f $SITE_SRC ]] || fail "Pull the production checkout first (missing $POOL_SRC or $SITE_SRC)."
command -v certbot >/dev/null || fail "certbot is not installed."
getent ahostsv4 "$HOST" >/dev/null || fail "$HOST does not resolve yet. Add the Cloudflare DNS record and wait a minute."

say "System user $USER_NAME"
if ! id "$USER_NAME" >/dev/null 2>&1; then
  useradd --system --home-dir "$STATE_DIR" --shell /usr/sbin/nologin "$USER_NAME"
fi
# The whole point: staging must not reach production secrets.
if id -nG "$USER_NAME" | tr ' ' '\n' | grep -qx www-data; then
  fail "$USER_NAME must not be in the www-data group."
fi
# The staging user must not be able to write to these parents, or it could swap the
# directories root works on below for symlinks.
for parent in /var/lib /var/www /etc; do
  no_symlink "$parent"
  if as_staging test -w "$parent"; then
    fail "$USER_NAME can write to $parent. Stop and check permissions/ACLs."
  fi
done
no_symlink "$STATE_DIR" "$ETC_DIR" "$APP_DIR"
install -d -o "$USER_NAME" -g "$USER_NAME" -m 0750 "$STATE_DIR"
install -d -o root -g "$USER_NAME" -m 0750 "$ETC_DIR"
# Inside staging-owned directories: as the staging user, never as root.
as_staging mkdir -p "$STATE_DIR/image-originals"
as_staging chmod 0750 "$STATE_DIR/image-originals"
check_production_isolation

say "Checkout $APP_DIR"
if [[ ! -d $APP_DIR/.git ]]; then
  install -d -o "$USER_NAME" -g "$USER_NAME" -m 0755 "$APP_DIR"
  as_staging git clone --quiet --branch main "$REPO_URL" "$APP_DIR"
fi
as_staging mkdir -p "$APP_DIR/uploads"
as_staging chmod 0755 "$APP_DIR" "$APP_DIR/uploads"

mysql_root() { mysql --protocol=socket -uroot "$@"; }
secret() { openssl rand -hex 32; }
# Long random hex plus one upper-case letter, symbol and digit, so a MySQL password
# policy (if enabled) accepts it. No quotes or backslashes: safe in SQL, .env and .cnf.
db_password() { printf '%sQ-x9' "$(openssl rand -hex 20)"; }

say "Database $DB_NAME"
if [[ -f $ENV_FILE ]]; then
  echo "Keeping existing $ENV_FILE and database passwords."
else
  db_pass=$(db_password)
  migrator_pass=$(db_password)
  mysql_root <<SQL
CREATE DATABASE IF NOT EXISTS \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS '$DB_USER'@'localhost' IDENTIFIED BY '$db_pass';
ALTER USER '$DB_USER'@'localhost' IDENTIFIED BY '$db_pass';
CREATE USER IF NOT EXISTS '$DB_MIGRATOR'@'localhost' IDENTIFIED BY '$migrator_pass';
ALTER USER '$DB_MIGRATOR'@'localhost' IDENTIFIED BY '$migrator_pass';
GRANT SELECT, INSERT, UPDATE, DELETE ON \`$DB_NAME\`.* TO '$DB_USER'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP, INDEX, REFERENCES ON \`$DB_NAME\`.* TO '$DB_MIGRATOR'@'localhost';
SQL

  umask 077
  tmp=$(mktemp)
  cat >"$tmp" <<ENV
# staging.splyto.eu. Every setting is here on purpose: nothing may come from production.
TRIP_APP_DEBUG=0
TRIP_PUBLIC_BASE_URL=https://$HOST
TRIP_APP_BASE_URL=https://$HOST
TRIP_TRUST_PROXY_HEADERS=1
TRIP_ADMIN_PANEL_HOST=admin.staging.invalid

TRIP_DB_HOST=localhost
TRIP_DB_NAME=$DB_NAME
TRIP_DB_USER=$DB_USER
TRIP_DB_PASS=$db_pass
TRIP_DB_TABLE_PREFIX=trip_

TRIP_AUTH_ACCESS_TOKEN_SECRET=$(secret)
TRIP_REGISTER_PROOF_SECRET=$(secret)
TRIP_PRIVATE_MEDIA_SIGNING_SECRET=$(secret)
TRIP_SOCIAL_TOKEN_ENCRYPTION_KEY=$(secret)
TRIP_ADMIN_KEY=$(secret)
TRIP_ADMIN_TOTP_ENCRYPTION_KEY=$(secret)
TRIP_IMAGE_ORIGINALS_DIR=$STATE_DIR/image-originals

# No email: with an empty key the API sends nothing. Accounts work without confirming.
TRIP_RESEND_API_KEY=
TRIP_RESEND_FROM_ADDRESS=
TRIP_EMAIL_VERIFICATION_REQUIRED=0

# No push, no Apple/Google sign-in, no receipt AI (no provider keys on staging).
TRIP_PUSH_ENABLED=0
TRIP_SOCIAL_AUTH_ENABLED=0
TRIP_OPENAI_API_KEY=
ENV
  install -o root -g "$USER_NAME" -m 0640 "$tmp" "$ENV_FILE"
  printf '[client]\nhost=localhost\nuser=%s\npassword=%s\n' "$DB_MIGRATOR" "$migrator_pass" >"$tmp"
  install -o "$USER_NAME" -g "$USER_NAME" -m 0600 "$tmp" "$MIGRATOR_CNF"
  rm -f "$tmp"
  umask 022
  unset db_pass migrator_pass
fi

# The structure comes from production, without any data: sql/schema.sql lags behind
# the migrations (tables created by migrations or by code are missing there), so it
# cannot reproduce production. Every migration in this checkout is then marked applied.
prod_db=$(grep -m1 '^TRIP_DB_NAME=' /etc/splyto/splyto.env | cut -d= -f2- | tr -d "\"'")
[[ $prod_db =~ ^[A-Za-z0-9_]+$ && $prod_db != "$DB_NAME" ]] || fail "Could not read the production database name."
migrations_table=trip_schema_migrations
structure() {
  mysql_root -N -e "SELECT TABLE_NAME, COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE, IFNULL(COLUMN_DEFAULT, 'NULL')
    FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = '$1' AND TABLE_NAME <> '$migrations_table'
    ORDER BY TABLE_NAME, ORDINAL_POSITION"
}

if [[ $REBUILD_DB == 1 ]]; then
  say "Rebuilding $DB_NAME (staging data is deleted)"
  mysql_root -e "DROP DATABASE IF EXISTS \`$DB_NAME\`; CREATE DATABASE \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
fi

tables=$(mysql_root -N -e "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='$DB_NAME'")
if [[ $tables == 0 ]]; then
  say "Structure of the production database (no data), then mark every migration as applied"
  mysqldump --protocol=socket -uroot --no-data --skip-comments --skip-triggers --no-tablespaces \
      --single-transaction --set-gtid-purged=OFF --ignore-table="$prod_db.$migrations_table" "$prod_db" \
    | sed -E 's/ AUTO_INCREMENT=[0-9]+//' \
    | mysql_root "$DB_NAME"
  as_staging TRIP_ENV_FILE="$ENV_FILE" TRIP_MIGRATION_CREDENTIALS_FILE="$MIGRATOR_CNF" \
    php "$APP_DIR/scripts/run_migrations.php" --baseline >/dev/null
else
  say "Pending migrations"
  as_staging TRIP_ENV_FILE="$ENV_FILE" TRIP_MIGRATION_CREDENTIALS_FILE="$MIGRATOR_CNF" \
    php "$APP_DIR/scripts/run_migrations.php"
fi

if diff <(structure "$prod_db") <(structure "$DB_NAME") >/dev/null; then
  echo "Staging tables and columns match production."
else
  echo "Note: staging tables or columns differ from production (expected after a branch with new migrations; use --rebuild-db to start again)."
fi

say "PHP pool"
install -o root -g root -m 0644 "$POOL_SRC" "$POOL_DST"
php-fpm8.3 -t
systemctl reload php8.3-fpm
for _ in 1 2 3 4 5; do [[ -S /run/php/php8.3-fpm-splyto-staging.sock ]] && break; sleep 1; done
[[ -S /run/php/php8.3-fpm-splyto-staging.sock ]] || fail "Staging PHP socket did not appear."

say "Certificate for $HOST"
install -d -m 0700 "$NGINX_BACKUPS"
if [[ ! -f /etc/letsencrypt/live/$HOST/fullchain.pem ]]; then
  # Port 80 only, so certbot can answer the challenge before the HTTPS block exists.
  cat >"$SITE_DST" <<NGINX
server {
    include /etc/nginx/snippets/cloudflare-origin-only.conf;
    listen 80;
    server_name $HOST;
    location / { return 404; }
}
NGINX
  nginx -t
  systemctl reload nginx
  certbot certonly --nginx -d "$HOST" --non-interactive --keep-until-expiring
fi

say "nginx site"
[[ -f $SITE_DST ]] && cp -p "$SITE_DST" "$NGINX_BACKUPS/staging.splyto.eu.$(date +%Y%m%d%H%M%S)"
install -o root -g root -m 0644 "$SITE_SRC" "$SITE_DST"
if ! nginx -t; then
  rm -f "$SITE_DST"
  nginx -t && systemctl reload nginx
  fail "nginx rejected the staging site; it was removed again."
fi
systemctl reload nginx

say "Checks"
as_staging TRIP_ENV_FILE="$ENV_FILE" php "$APP_DIR/scripts/check_security_limits.php" >/dev/null \
  || fail "Security limits check failed on staging."
me=$(status "https://$HOST/api/api.php?action=me")
unknown=$(status "https://$HOST/api/api.php?action=unknown")
prod=$(status "https://splyto.eu/api/api.php?action=me")
echo "staging me=$me (expect 401), unknown=$unknown (expect 404); production me=$prod (expect 401)"
[[ $me == 401 && $unknown == 404 && $prod == 401 ]] || fail "A check did not answer as expected."
echo "Staging is ready at https://$HOST"
