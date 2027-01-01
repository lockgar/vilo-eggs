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
mkdir -p config library
export SERVER_PORT KOMGA_CONFIGDIR="$HOME/config" JAVA_TOOL_OPTIONS="-Duser.home=$HOME"
cd /app
jar=$(find /app -name 'komga*.jar' | head -1)
if [ -n "$jar" ]; then exec java -jar "$jar"; fi
if [ -f /app/jib-main-class-file ]; then exec java -cp "$(cat /app/jib-classpath-file)" "$(cat /app/jib-main-class-file)"; fi
ls /app
exec java -cp '/app/resources:/app/classes:/app/libs/*' org.gotson.komga.KomgaApplicationKt
