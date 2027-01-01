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
mkdir -p originals storage import
export PHOTOPRISM_ORIGINALS_PATH="$HOME/originals" PHOTOPRISM_STORAGE_PATH="$HOME/storage" PHOTOPRISM_IMPORT_PATH="$HOME/import" PHOTOPRISM_ADMIN_PASSWORD="$SERVICE_PASSWORD" PHOTOPRISM_HTTP_PORT="$SERVER_PORT" PHOTOPRISM_DATABASE_DRIVER=sqlite PHOTOPRISM_CONFIG_PATH="$HOME/storage/config" PHOTOPRISM_DISABLE_TLS=true
exec photoprism start
