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
cat > zabbix.php <<'PHP'
<?php
$DB=['TYPE'=>'MYSQL','SERVER'=>getenv('DB_HOST'),'PORT'=>'3306','DATABASE'=>getenv('DB_NAME'),'USER'=>getenv('DB_USER'),'PASSWORD'=>getenv('DB_PASSWORD'),'SCHEMA'=>'','ENCRYPTION'=>false];
$ZBX_SERVER='127.0.0.1';
$ZBX_SERVER_PORT='10051';
$ZBX_SERVER_NAME='ViLo';
$IMAGE_FORMAT_DEFAULT=IMAGE_FORMAT_PNG;
PHP
cat > server.conf <<CONF
LogType=console
PidFile=$TMPDIR/zabbix.pid
SocketDir=$TMPDIR
DBHost=$DB_HOST
DBName=$DB_NAME
DBUser=$DB_USER
DBPassword=$DB_PASSWORD
CONF
/usr/sbin/zabbix_server -f -c "$HOME/server.conf" &
zpid=$!
export APACHE_RUN_DIR="$TMPDIR" APACHE_LOCK_DIR="$TMPDIR" APACHE_PID_FILE="$TMPDIR/httpd.pid" APACHE_LOG_DIR="$TMPDIR" APACHE_RUN_USER="#$(id -u)" APACHE_RUN_GROUP="#$(id -g)"
apache2 -DFOREGROUND &
apid=$!
trap 'kill "$apid" "$zpid" || true; wait; exit 0' TERM INT
ready /
while kill -0 "$zpid" && kill -0 "$apid"; do sleep 2; done
exit 1
