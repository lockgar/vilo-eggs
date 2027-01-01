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
mkdir -p workspace
export CB_SERVER_PORT="$SERVER_PORT" CB_WORKSPACE_LOCATION="$HOME/workspace" JAVA_TOOL_OPTIONS="-Duser.home=$HOME"
mkdir -p runtime
cp -Rf /opt/cloudbeaver/. runtime/
cd runtime
sed -i "s/8978/$SERVER_PORT/g" conf/cloudbeaver.conf
exec ./run-cloudbeaver-server.sh
