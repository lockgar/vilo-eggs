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
[ "${#QDRANT__SERVICE__API_KEY}" -ge 24 ] || exit 1
ready /readyz
export QDRANT__SERVICE__HTTP_PORT="$SERVER_PORT" QDRANT__STORAGE__STORAGE_PATH="$HOME/storage" QDRANT__STORAGE__SNAPSHOTS_PATH="$HOME/snapshots" QDRANT__TELEMETRY_DISABLED=true
cd /qdrant
exec ./qdrant
