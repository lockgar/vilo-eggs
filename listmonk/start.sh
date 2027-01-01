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
ready /
export LISTMONK_app__address="0.0.0.0:$SERVER_PORT" LISTMONK_db__host="$DB_HOST" LISTMONK_db__port=5432 LISTMONK_db__user="$DB_USER" LISTMONK_db__password="$DB_PASSWORD" LISTMONK_db__database="$DB_NAME" LISTMONK_db__ssl_mode=disable
mkdir -p uploads
/listmonk/listmonk --config="" --install --idempotent --yes
/listmonk/listmonk --config="" --upgrade --yes
exec /listmonk/listmonk --config=""
