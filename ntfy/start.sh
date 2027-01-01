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
export NTFY_LISTEN_HTTP=":$SERVER_PORT" NTFY_CACHE_FILE="$HOME/cache.db" NTFY_AUTH_FILE="$HOME/auth.db" NTFY_AUTH_DEFAULT_ACCESS=deny-all NTFY_ATTACHMENT_CACHE_DIR="$HOME/attachments"
ready /v1/health
exec ntfy serve
