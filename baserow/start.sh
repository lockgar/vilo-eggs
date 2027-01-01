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
if [ ! -s secret ]; then od -An -N32 -tx1 /dev/urandom | tr -d ' \n' > secret; fi
secret=$(cat secret)
export BASEROW_PUBLIC_URL="$APP_URL" SECRET_KEY="$secret" BASEROW_JWT_SIGNING_KEY="$secret" MEDIA_ROOT="$HOME/media" BASEROW_MEDIA_ROOT="$HOME/media" DJANGO_SETTINGS_MODULE=baserow.config.settings.base DATABASE_URL REDIS_URL
mkdir -p media
cd /baserow/backend
python3 src/baserow/manage.py migrate --noinput
gunicorn -b 127.0.0.1:8000 -k uvicorn.workers.UvicornWorker baserow.config.asgi:application &
api=$!
celery -A baserow worker --concurrency=1 -Q celery,export,service,field_updates &
worker=$!
cd /baserow/web-frontend
export PORT=3000 HOST=127.0.0.1 PRIVATE_BACKEND_URL=http://127.0.0.1:8000 PUBLIC_BACKEND_URL="$APP_URL" PUBLIC_WEB_FRONTEND_URL="$APP_URL"
node --import ./env-remap.mjs .output/server/index.mjs &
ui=$!
cat > "$HOME/Caddyfile" <<CONF
{
 admin off
 persist_config off
}
http://:$SERVER_PORT {
 reverse_proxy /api/* 127.0.0.1:8000
 reverse_proxy /ws/* 127.0.0.1:8000
 handle_path /media/* {
  root * /home/container/media
  file_server
 }
 reverse_proxy 127.0.0.1:3000
}
CONF
caddy run --config "$HOME/Caddyfile" --adapter caddyfile &
web=$!
trap 'kill "$web" "$api" "$ui" "$worker" 2>/dev/null || true; wait; exit 0' TERM INT
while kill -0 "$web" "$api" "$ui" "$worker"; do sleep 2; done
exit 1
