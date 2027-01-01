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
mkdir -p assets
if [ ! -f assets/config.yml ]; then cp -R /web/assets/. assets/; cp /web/assets/config.yml.dist assets/config.yml || test -f assets/config.yml; fi
printf ":%s {\n handle /assets/* {\n root * /home/container\n file_server\n }\n root * /web\n try_files {path} /index.html\n file_server\n}\n" "$SERVER_PORT" > Caddyfile
exec caddy run --config "$HOME/Caddyfile" --adapter caddyfile
