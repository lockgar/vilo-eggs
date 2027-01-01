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
ready /api/ping
mkdir -p storage
touch storage/.env
export DATABASE_URL="file:$HOME/storage/anythingllm.db"
export STORAGE_DIR="$HOME/storage" SERVER_PORT JWT_SECRET="$SERVICE_PASSWORD" DISABLE_TELEMETRY=true
cd /app
exec bash /usr/local/bin/docker-entrypoint.sh
