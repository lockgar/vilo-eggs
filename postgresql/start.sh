#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
(until PGPASSWORD="$SERVICE_PASSWORD" psql -h 127.0.0.1 -p "$SERVER_PORT" -U postgres -d app -Atc "select 1" >/dev/null 2>&1; do sleep 1; done; echo 'ViLo ready') &
export PGDATA="$HOME/pgdata" POSTGRES_DB=app POSTGRES_USER=postgres POSTGRES_PASSWORD="$SERVICE_PASSWORD" PGPORT="$SERVER_PORT" PGHOST="$TMPDIR"
export POSTGRES_INITDB_ARGS="--encoding=UTF8 --locale=C.UTF-8 --auth-host=scram-sha-256"
exec docker-entrypoint.sh postgres -p "$SERVER_PORT" -c unix_socket_directories="$TMPDIR" -c listen_addresses='*' 
