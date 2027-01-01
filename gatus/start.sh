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
export GATUS_CONFIG_PATH="$HOME/config.yaml"
if [ ! -f config.yaml ]; then
cat >config.yaml <<EOF
web:
  port: $SERVER_PORT
storage:
  type: sqlite
  path: $HOME/status.db
endpoints:
  - name: Gatus
    url: "http://127.0.0.1:$SERVER_PORT/health"
    interval: 1m
    conditions: ["[STATUS] == 200"]
EOF
fi
exec /gatus
