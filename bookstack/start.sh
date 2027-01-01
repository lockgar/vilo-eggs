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
export APP_ENV=production APP_DEBUG=false
: "${APP_URL:?Set APP_URL}"
if [ ! -s key ]; then php -r 'echo "base64:".base64_encode(random_bytes(32));' > key; fi
export APP_KEY="$(cat key)"
if [ ! -e www ]; then mkdir -p stage; cp -R /app/www/. stage/; mv stage www; fi
cd www
: "${DB_HOST:?}" "${DB_DATABASE:?}" "${DB_USERNAME:?}" "${DB_PASSWORD:?}"
export DB_CONNECTION=mysql
php artisan migrate --force
ready /
exec /sbin/tini -g -- php artisan serve --host=0.0.0.0 --port="$SERVER_PORT" --no-reload
