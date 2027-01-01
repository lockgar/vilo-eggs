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
ready /languages
export LT_HOST=0.0.0.0 LT_PORT="$SERVER_PORT" LT_LOAD_ONLY=en,hu LT_DISABLE_WEB_UI=false
exec libretranslate --host 0.0.0.0 --port "$SERVER_PORT" --load-only en,hu
