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
if [ "${1:-}" != admin ]; then ready /; fi
if [ ! -s secret ]; then od -An -N32 -tx1 /dev/urandom | tr -d ' \n' > secret; fi
secret=$(cat secret)
mkdir -p data media consume export
export PAPERLESS_URL="$APP_URL" PAPERLESS_SECRET_KEY="$secret" PAPERLESS_REDIS="$REDIS_URL" PAPERLESS_DATA_DIR="$HOME/data" PAPERLESS_MEDIA_ROOT="$HOME/media" PAPERLESS_CONSUMPTION_DIR="$HOME/consume" PAPERLESS_EXPORT_DIR="$HOME/export" PAPERLESS_LOGGING_DIR="$HOME/data/log" PAPERLESS_STATICDIR=/usr/src/paperless/static
cd /usr/src/paperless/src
if [ "${1:-}" = admin ]; then exec python3 manage.py createsuperuser; fi
python3 manage.py migrate --noinput
celery -A paperless worker -c 1 -B --schedule="$HOME/data/schedule" &
worker=$!
python3 manage.py document_consumer &
consumer=$!
granian --interface asginl --host 0.0.0.0 --port "$SERVER_PORT" paperless.asgi:application &
web=$!
trap 'kill "$web" "$worker" "$consumer" 2>/dev/null || true; wait; exit 0' TERM INT
while kill -0 "$worker" "$consumer" "$web"; do sleep 2; done
exit 1
