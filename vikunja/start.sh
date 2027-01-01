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
ready /api/v1/info
if [ ! -s secret ]; then od -An -N32 -tx1 /dev/urandom | tr -d ' \n' > secret; fi
secret=$(cat secret)
mkdir -p files
export VIKUNJA_SERVICE_PUBLICURL="$APP_URL/" VIKUNJA_SERVICE_JWTSECRET="$secret" VIKUNJA_DATABASE_TYPE=sqlite VIKUNJA_DATABASE_PATH="$HOME/vikunja.db" VIKUNJA_FILES_BASEPATH="$HOME/files" VIKUNJA_SERVICE_INTERFACE=":$SERVER_PORT"
exec /bin/vikunja
