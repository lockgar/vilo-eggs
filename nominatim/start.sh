#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
ready() {
  (while ! curl -fsS --max-time 3 "http://127.0.0.1:$SERVER_PORT$1" >/dev/null 2>&1; do sleep 2; done; echo "ViLo ready") &
}
: "${PBF_URL:=https://download.geofabrik.de/europe/hungary-latest.osm.pbf}"
if [ -e region ] && [ "$(cat region)" != "$PBF_URL" ]; then echo "Use a fresh volume for a new region"; exit 1; fi
if [ ! -e map.osm.pbf ]; then
 printf '%s' "$PBF_URL" > region
 curl --proto '=https' --proto-redir '=https' -fL --retry 5 --retry-connrefused --retry-all-errors "$PBF_URL" -o map.part
 mv map.part map.osm.pbf
fi
cp /etc/passwd "$HOME/passwd"
echo "container:x:$(id -u):$(id -g)::/home/container:/bin/sh" >> "$HOME/passwd"
export NSS_WRAPPER_PASSWD="$HOME/passwd" NSS_WRAPPER_GROUP=/etc/group LD_PRELOAD=libnss_wrapper.so
export PGHOST="$HOME/socket" PGDATA="$HOME/pgdata" PGUSER=container
mkdir -p "$PGHOST" project
chmod 700 "$PGHOST"
[ -e "$PGDATA/PG_VERSION" ] || initdb -U container -E UTF8 --locale=C.UTF-8
pg_ctl -o "-k $PGHOST -c listen_addresses='' -c dynamic_shared_memory_type=mmap" -w start
trap 'pg_ctl -m fast -w stop' EXIT
trap 'exit 0' INT TERM
cd project
export NOMINATIM_DATABASE_DSN="pgsql:dbname=nominatim;host=$PGHOST;user=container"
if [ ! -e imported ]; then
 psql -d postgres -Atc "select 1 from pg_roles where rolname='www-data'" | grep -q 1 || createuser www-data
 if [ -e importing ]; then dropdb --if-exists nominatim; fi
 touch importing
 nominatim import --osm-file "$HOME/map.osm.pbf" --threads 2
 mv importing imported
fi
ready /status
uvicorn --factory nominatim_api.server.falcon.server:run_wsgi --host 0.0.0.0 --port "$SERVER_PORT" &
pid=$!
trap 'kill "$pid" || true; wait "$pid" || true; exit 0' INT TERM
wait "$pid"
