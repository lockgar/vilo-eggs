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
mkdir -p runtime
cp -Rf /kavita/. runtime/
cd runtime
for f in appsettings-init.json config/appsettings.json; do if [ -e "$f" ]; then sed -i "s/5000/$SERVER_PORT/g" "$f"; fi; done
export DOTNET_BUNDLE_EXTRACT_BASE_DIR="$TMPDIR" ASPNETCORE_URLS="http://0.0.0.0:$SERVER_PORT"
exec ./Kavita --urls "$ASPNETCORE_URLS"
