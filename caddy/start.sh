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
mkdir -p www
if [ ! -e www/index.html ] && [ -z "$(ls -A www)" ]; then echo '<h1>ViLo Caddy</h1>' > www/index.html; fi
exec caddy file-server --root "$HOME/www" --listen ":$SERVER_PORT"
