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
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
ready /
mkdir -p data
export USER=container PGADMIN_SETUP_EMAIL="$ADMIN_EMAIL" PGADMIN_SETUP_PASSWORD="$SERVICE_PASSWORD" PYTHONDONTWRITEBYTECODE=1
cd /pgadmin4
if [ ! -s "$HOME/data/pgadmin4.db" ]; then /venv/bin/python3 run_pgadmin.py; fi
exec /venv/bin/gunicorn --bind "0.0.0.0:$SERVER_PORT" -w 1 --threads 4 -c gunicorn_config.py run_pgadmin:app
