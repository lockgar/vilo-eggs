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
ready /health
echo "$APP_URL" | grep -Eq '^https://[a-zA-Z0-9.-]+(:[0-9]+)?$' || exit 1
cat > tmp/headscale.yaml <<CONF
server_url: "$APP_URL"
listen_addr: 0.0.0.0:$SERVER_PORT
metrics_listen_addr: 127.0.0.1:9090
grpc_listen_addr: 127.0.0.1:50443
noise:
  private_key_path: $HOME/noise_private.key
prefixes:
  v4: 100.64.0.0/10
  v6: fd7a:115c:a1e0::/48
derp:
  urls: ["https://controlplane.tailscale.com/derpmap/default"]
  auto_update_enabled: true
  update_frequency: 24h
database:
  type: sqlite
  sqlite:
    path: $HOME/db.sqlite
dns:
  magic_dns: false
  override_local_dns: false
disable_check_updates: true
unix_socket: $TMPDIR/headscale.sock
CONF
exec headscale serve -c tmp/headscale.yaml
