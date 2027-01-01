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
ready /openapi.json
mkdir -p web
cp -R /opt/ui/. web/
if [ ! -e openapi.json ]; then echo '{"openapi":"3.0.3","info":{"title":"ViLo API","version":"1"},"paths":{}}' > openapi.json; fi
cp openapi.json web/openapi.json
echo 'window.onload=()=>SwaggerUIBundle({url:"./openapi.json",dom_id:"#swagger-ui",validatorUrl:null})' > web/swagger-initializer.js
exec caddy file-server --root "$HOME/web" --listen ":$SERVER_PORT"
