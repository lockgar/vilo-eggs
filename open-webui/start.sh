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
ready /health
mkdir -p data
export DATA_DIR="$HOME/data" WEBUI_SECRET_KEY="$SERVICE_PASSWORD" HF_HOME="$HOME/hf" RAG_EMBEDDING_MODEL_AUTO_UPDATE=false WHISPER_MODEL_AUTO_UPDATE=false OFFLINE_MODE=true
cd /app/backend
exec python -m uvicorn open_webui.main:app --host 0.0.0.0 --port "$SERVER_PORT"
