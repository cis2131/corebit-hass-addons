#!/bin/sh
# CoreBit HA add-on orchestrator.
# Brings up a self-contained PostgreSQL under the persistent /data volume, then execs
# CoreBit's own entrypoint (which waits for the DB, runs the idempotent migrations, and
# starts the app). Everything persistent lives under /data so it survives restarts and
# is captured by Home Assistant snapshots.
set -e

DATA=/data
PGDATA="$DATA/postgres"
SECRETS="$DATA/secrets"
mkdir -p "$SECRETS"

log() { echo "[CoreBit-addon] $*"; }

# Mark this instance as a Home Assistant add-on so telemetry/updates report "haos"
# (it runs the Docker image, so it would otherwise look like a plain Docker install).
export COREBIT_DEPLOYMENT=haos

# --- Persisted secrets (generated once, reused forever) ---------------------
gen_secret() { head -c "${2:-32}" /dev/urandom | base64 | tr -d '/+=\n'; }

if [ ! -s "$SECRETS/pg_password" ]; then gen_secret x 24 > "$SECRETS/pg_password"; fi
if [ ! -s "$SECRETS/session_secret" ]; then gen_secret x 48 > "$SECRETS/session_secret"; fi

PG_PASSWORD="$(cat "$SECRETS/pg_password")"
export SESSION_SECRET="$(cat "$SECRETS/session_secret")"

# NOTE: the app's DB connection env (PGHOST/PGUSER/PGPASSWORD/DATABASE_URL) is exported
# LATER, AFTER the role/database are bootstrapped — otherwise the admin psql calls below
# would inherit PGUSER=corebit/PGHOST=127.0.0.1 and try to authenticate as a role that
# doesn't exist yet over TCP (md5), instead of as the postgres superuser over the socket.

# Run an admin SQL statement as the postgres superuser over the local trust socket.
psql_admin() {
  su postgres -c "psql -h /run/postgresql -U postgres -d postgres -v ON_ERROR_STOP=1 -tAc \"$1\""
}

# --- Initialise the cluster on first boot -----------------------------------
if [ ! -s "$PGDATA/PG_VERSION" ]; then
  log "Initialising bundled PostgreSQL cluster at $PGDATA"
  mkdir -p "$PGDATA"
  chown -R postgres:postgres "$PGDATA"
  su postgres -c "initdb -D '$PGDATA' -E UTF8 --locale=C --auth-local=trust --auth-host=md5"
fi
chown -R postgres:postgres "$PGDATA"

# --- Start PostgreSQL -------------------------------------------------------
# The Unix-socket dir lives on tmpfs (/run) and is wiped every boot, so (re)create
# it and hand it to the postgres user before start, else pg_ctl fails with
# "could not create lock file /run/postgresql/.s.PGSQL.5432.lock".
mkdir -p /run/postgresql
chown postgres:postgres /run/postgresql
log "Starting PostgreSQL"
su postgres -c "pg_ctl -D '$PGDATA' -o '-c listen_addresses=127.0.0.1 -p 5432 -c unix_socket_directories=/run/postgresql' -w -t 60 start"

# --- Ensure role + database exist (as postgres superuser via the trust socket) ---
if ! psql_admin "SELECT 1 FROM pg_roles WHERE rolname='corebit'" | grep -q 1; then
  log "Creating role 'corebit'"
  psql_admin "CREATE ROLE corebit LOGIN SUPERUSER PASSWORD '${PG_PASSWORD}'"
else
  # Keep the password in sync with the persisted secret (idempotent).
  psql_admin "ALTER ROLE corebit WITH PASSWORD '${PG_PASSWORD}'" >/dev/null 2>&1 || true
fi
if ! psql_admin "SELECT 1 FROM pg_database WHERE datname='corebit'" | grep -q 1; then
  log "Creating database 'corebit'"
  psql_admin "CREATE DATABASE corebit OWNER corebit"
fi

# --- Now export the app's DB connection env (role + db now exist) ------------
export PGHOST=127.0.0.1
export PGPORT=5432
export PGUSER=corebit
export PGDATABASE=corebit
export PGPASSWORD="$PG_PASSWORD"
export DATABASE_URL="postgresql://corebit:${PG_PASSWORD}@127.0.0.1:5432/corebit"

# --- Stop Postgres cleanly when the container stops -------------------------
term() {
  log "Shutting down"
  su postgres -c "pg_ctl -D '$PGDATA' -m fast -w stop" >/dev/null 2>&1 || true
  exit 0
}
trap term TERM INT

# --- Hand off to CoreBit's normal entrypoint --------------------------------
# It waits for pg_isready on 127.0.0.1, applies migrations.sql, and starts the app.
log "Starting CoreBit"
cd /app
if [ -x /app/entrypoint.sh ]; then
  exec /app/entrypoint.sh
elif [ -x /app/docker/entrypoint.sh ]; then
  exec /app/docker/entrypoint.sh
else
  # Fallback: start the app directly (startup migrations self-heal the schema).
  exec node dist/index.js
fi
