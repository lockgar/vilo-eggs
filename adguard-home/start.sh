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
mkdir -p work
if [ ! -s AdGuardHome.yaml ]; then
 [ "${#SERVICE_PASSWORD}" -ge 24 ] && [ "${#SERVICE_PASSWORD}" -le 72 ] || exit 1
 hash=$(printf '%s\n' "$SERVICE_PASSWORD" | htpasswd -niBC 12 admin | cut -d: -f2)
 [ -n "$hash" ] || exit 1
 cat > AdGuardHome.yaml <<CONF
http:
  address: 0.0.0.0:$SERVER_PORT
users:
  - name: admin
    password: "$hash"
dns:
  bind_hosts: ["0.0.0.0"]
  port: 5353
  allowed_clients: ["127.0.0.1", "10.0.0.0/8", "192.168.0.0/16", "172.16.0.0/12"]
schema_version: 35
CONF
fi
exec /usr/local/bin/AdGuardHome --no-check-update -w "$HOME/work" -c "$HOME/AdGuardHome.yaml" --web-addr "0.0.0.0:$SERVER_PORT"
