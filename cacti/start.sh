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
: "${DB_HOST:?}" "${DB_NAME:?}" "${DB_USER:?}" "${DB_PASSWORD:?}"
[ -d www ] || cp -R /opt/cacti www
cp www/include/config.php.dist www/include/config.php
cat >> www/include/config.php <<'PHP'

$database_hostname=getenv('DB_HOST');
$database_default=getenv('DB_NAME');
$database_username=getenv('DB_USER');
$database_password=getenv('DB_PASSWORD');
$url_path='/';
PHP
(while sleep 300; do php www/poller.php; done) &
ready /
export APACHE_RUN_DIR="$TMPDIR" APACHE_LOCK_DIR="$TMPDIR" APACHE_PID_FILE="$TMPDIR/httpd.pid" APACHE_LOG_DIR="$TMPDIR" APACHE_RUN_USER="#$(id -u)" APACHE_RUN_GROUP="#$(id -g)"
exec apache2 -DFOREGROUND
