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
ready /api/server/ping
mkdir -p media
export IMMICH_MEDIA_LOCATION="$HOME/media" IMMICH_PORT="$SERVER_PORT" IMMICH_HOST=0.0.0.0 DB_HOSTNAME="$DB_HOST" DB_USERNAME="$DB_USER" DB_DATABASE_NAME="$DB_NAME" REDIS_HOSTNAME="$REDIS_HOST" IMMICH_MACHINE_LEARNING_ENABLED=false
cd /usr/src/app
exec start.sh
