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
: "${RELAY_HOST:?Set RELAY_HOST}"
[ "$SERVER_PORT" -le 65532 ] && [ "$SERVER_PORT" -ge 1025 ] || exit 1
hbbs -p "$SERVER_PORT" -r "$RELAY_HOST:$((SERVER_PORT+1))" -k _ &
a=$!
trap 'kill "$a" ${b:-} 2>/dev/null || true; wait; exit 0' INT TERM
until [ -s id_ed25519.pub ]; do kill -0 "$a"; sleep 1; done
hbbr -p "$((SERVER_PORT+1))" -k _ &
b=$!
until nc -z 127.0.0.1 "$SERVER_PORT" && nc -z 127.0.0.1 "$((SERVER_PORT+1))"; do kill -0 "$a" "$b"; sleep 1; done
echo 'ViLo ready'
while kill -0 "$a" && kill -0 "$b"; do sleep 2; done
exit 1
