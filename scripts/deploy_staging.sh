#!/usr/bin/env bash
# Puts a branch (default: main) on staging.splyto.eu and runs its pending migrations
# against the staging database only. Plan: docs/operations/staging.md in the owner's local checkout (docs/operations is not published).
#
#   sudo bash /var/www/splyto/scripts/deploy_staging.sh                 # main
#   sudo bash /var/www/splyto/scripts/deploy_staging.sh feat/some-branch
#
# Production is not touched. Uploaded files on staging are kept (uploads/ is not in git).
# Migrations a branch applied stay in the staging database after switching branches;
# reset the database as described in the doc when that matters.
set -euo pipefail

BRANCH=${1:-main}
USER_NAME=splyto-staging
APP_DIR=/var/www/splyto-staging
ENV_FILE=/etc/splyto-staging/staging.env
MIGRATOR_CNF=/etc/splyto-staging/migrations.cnf
HOST=staging.splyto.eu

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
    -p WorkingDirectory=/var/lib/splyto-staging \
    /usr/bin/env -i HOME=/var/lib/splyto-staging PATH=/usr/bin:/bin "$@"
}

[[ $EUID -eq 0 ]] || fail "Run with sudo."
[[ $BRANCH =~ ^[A-Za-z0-9._/-]+$ && $BRANCH != -* && $BRANCH != *..* ]] || fail "Invalid branch name."
[[ -d $APP_DIR/.git && -f $ENV_FILE ]] || fail "Staging is not set up; run scripts/setup_staging.sh first."

as_staging git -C "$APP_DIR" fetch --quiet --prune origin
as_staging git -C "$APP_DIR" rev-parse --verify --quiet "refs/remotes/origin/$BRANCH" >/dev/null \
  || fail "Branch $BRANCH is not on GitHub."
as_staging git -C "$APP_DIR" checkout --quiet -B staging "origin/$BRANCH"
as_staging git -C "$APP_DIR" reset --quiet --hard "origin/$BRANCH"
echo "Staging now runs $BRANCH at $(as_staging git -C "$APP_DIR" log -1 --format='%h %s')"

as_staging TRIP_ENV_FILE="$ENV_FILE" TRIP_MIGRATION_CREDENTIALS_FILE="$MIGRATOR_CNF" \
  php "$APP_DIR/scripts/run_migrations.php"
as_staging TRIP_ENV_FILE="$ENV_FILE" php "$APP_DIR/scripts/check_security_limits.php" >/dev/null \
  || fail "Security limits check failed on staging."

me=$(status "https://$HOST/api/api.php?action=me")
unknown=$(status "https://$HOST/api/api.php?action=unknown")
echo "staging me=$me (expect 401), unknown=$unknown (expect 404)"
[[ $me == 401 && $unknown == 404 ]] || fail "Staging did not answer as expected."
