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
export SERVER_PORT SYSTEM_ROOTURIPATH=/ DISABLE_ADDITIONAL_FEATURES=true
mkdir -p configs logs
ready /
exec java -Duser.home="$HOME" -Djava.io.tmpdir="$TMPDIR" -jar /vilo.jar --server.port="$SERVER_PORT"
