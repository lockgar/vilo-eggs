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
mkdir -p data
(until curl -fsS -H "Content-Type: application/json" -d '{"id":1,"jsonrpc":"2.0","method":"Server.GetStatus"}' "http://127.0.0.1:$SERVER_PORT/jsonrpc" 2>/dev/null | grep -q result; do sleep 2; done; echo "ViLo ready") &
[ -p stream ] || mkfifo stream
cat >snapserver.conf <<EOF
[http]
enabled = true
port = $SERVER_PORT
doc_root = /usr/share/snapserver/snapweb
[stream]
port = 1704
source = pipe://$HOME/stream?name=ViLo&mode=read
[tcp]
enabled = false
EOF
exec snapserver -c "$HOME/snapserver.conf" --server.datadir="$HOME/data"
