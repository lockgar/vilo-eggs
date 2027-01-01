#!/bin/sh
set -eu
case ${SERVER_PORT:-} in ''|*[!0-9]*|0*) echo 'Invalid SERVER_PORT'; exit 1;; esac
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -le 65535 ] || exit 1
(
 until curl -fsS "http://127.0.0.1:$SERVER_PORT/catalog.json" >/dev/null 2>&1; do sleep 1; done
 echo "ViLo ready"
) &
exec caddy run --config /etc/caddy/Caddyfile --adapter caddyfile
