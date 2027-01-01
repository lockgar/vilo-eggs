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
[ "${#GRAFANA_PASSWORD}" -ge 16 ] || { echo "Set GRAFANA_PASSWORD (16+ characters)"; exit 1; }
export GF_SECURITY_ADMIN_PASSWORD="$GRAFANA_PASSWORD" GF_SERVER_HTTP_PORT="$SERVER_PORT"
export GF_PATHS_DATA="$HOME/data" GF_PATHS_PLUGINS="$HOME/plugins" GF_PATHS_LOGS="$HOME/logs" GF_PLUGINS_PREINSTALL_DISABLED=true
mkdir -p "$GF_PATHS_DATA" "$GF_PATHS_PLUGINS" "$GF_PATHS_LOGS"
cd /usr/share/grafana
ready /api/health
exec grafana server --homepath /usr/share/grafana --config /etc/grafana/grafana.ini
