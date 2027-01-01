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
mkdir -p collections
python -c 'import os,bcrypt; print("app:"+bcrypt.hashpw(os.environ["SERVICE_PASSWORD"].encode(),bcrypt.gensalt()).decode())' > users
exec radicale --server-hosts "0.0.0.0:$SERVER_PORT" --storage-filesystem-folder "$HOME/collections" --auth-type htpasswd --auth-htpasswd-filename "$HOME/users" --auth-htpasswd-encryption bcrypt
