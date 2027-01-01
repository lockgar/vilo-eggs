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
export GITEA_WORK_DIR="$HOME" GITEA_CUSTOM="$HOME/custom" USER=git
mkdir -p custom/conf data
conf="$GITEA_CUSTOM/conf/app.ini"
if [ ! -e "$conf" ]; then
 printf '[server]\nHTTP_PORT = %s\nDISABLE_SSH = true\n[service]\nDISABLE_REGISTRATION = true\n' "$SERVER_PORT" > "$conf"
else
 sed -i "s/^HTTP_PORT *=.*/HTTP_PORT = $SERVER_PORT/" "$conf"
fi

exec forgejo web --config "$conf" --port "$SERVER_PORT"

