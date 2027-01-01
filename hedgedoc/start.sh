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
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
ready /
mkdir -p uploads
export CMD_PORT="$SERVER_PORT" CMD_DB_URL="sqlite:///$HOME/notes.sqlite" CMD_SESSION_SECRET="$SERVICE_PASSWORD" CMD_ALLOW_ANONYMOUS=false CMD_ALLOW_ANONYMOUS_EDITS=false CMD_DOMAIN=localhost CMD_ALLOW_ORIGIN=localhost
cd /hedgedoc
exec node app.js
