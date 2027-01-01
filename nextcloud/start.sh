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
if [ ! -e www ]; then
 mkdir -p stage
 cp -R /usr/src/nextcloud/. stage/
 mv stage www
fi
cmp /usr/src/nextcloud/version.php www/version.php || { echo "Manual Nextcloud upgrade required"; exit 1; }
ready /status.php
export APACHE_RUN_DIR="$TMPDIR" APACHE_LOCK_DIR="$TMPDIR" APACHE_PID_FILE="$TMPDIR/httpd.pid" APACHE_LOG_DIR="$TMPDIR" APACHE_RUN_USER="#$(id -u)" APACHE_RUN_GROUP="#$(id -g)"
exec apache2 -DFOREGROUND
