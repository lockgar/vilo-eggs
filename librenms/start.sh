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
if [ ! -s key ]; then php -r 'echo "base64:".base64_encode(random_bytes(32));' > key; fi
export APP_KEY="$(cat key)" APP_ENV=production APP_DEBUG=false DB_CONNECTION=mysql DB_PORT=3306 DB_DATABASE="$DB_NAME" DB_USERNAME="$DB_USER" SESSION_DRIVER=file CACHE_DRIVER=file LOG_CHANNEL=stderr
if [ ! -d www ]; then
 mkdir -p stage
 cp -R /opt/librenms/. stage/
 mv stage www
fi
cd www
mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/logs bootstrap/cache logs rrd
touch .env
php artisan migrate --force
(while sleep 60; do php artisan schedule:run; done) &
exec php -d session.save_path="$TMPDIR" -S "0.0.0.0:$SERVER_PORT" -t html html/index.php
