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
: "${MEILI_MASTER_KEY:?Set MEILI_MASTER_KEY}"
export MEILI_ENV=production MEILI_HTTP_ADDR="0.0.0.0:$SERVER_PORT" MEILI_DB_PATH="$HOME/data.ms" MEILI_NO_ANALYTICS=true
ready /health
exec tini -- /bin/meilisearch
