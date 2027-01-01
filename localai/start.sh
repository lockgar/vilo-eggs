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
ready /readyz
mkdir -p models backends configuration data
export LOCALAI_ADDRESS="0.0.0.0:$SERVER_PORT" LOCALAI_MODELS_PATH="$HOME/models" LOCALAI_BACKENDS_PATH="$HOME/backends" LOCALAI_CONFIG_DIR="$HOME/configuration" LOCALAI_DATA_PATH="$HOME/data" LOCALAI_API_KEY="$SERVICE_PASSWORD"
exec /local-ai run
