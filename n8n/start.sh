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
ready /healthz
if [ ! -s secret ]; then od -An -N32 -tx1 /dev/urandom | tr -d ' \n' > secret; fi
secret=$(cat secret)
export N8N_ENCRYPTION_KEY="$secret" N8N_PORT="$SERVER_PORT" N8N_LISTEN_ADDRESS=0.0.0.0 N8N_EDITOR_BASE_URL="$APP_URL" WEBHOOK_URL="$APP_URL/" N8N_DIAGNOSTICS_ENABLED=false
exec node /usr/local/lib/node_modules/n8n/bin/n8n start
