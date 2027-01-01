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
ready /health
mkdir -p data
export GOTIFY_SERVER_PORT="$SERVER_PORT" GOTIFY_DEFAULTUSER_PASS="$SERVICE_PASSWORD" GOTIFY_DATABASE_CONNECTION="$HOME/data/gotify.db" GOTIFY_UPLOADEDIMAGESDIR="$HOME/data/images"
exec /app/gotify-app
