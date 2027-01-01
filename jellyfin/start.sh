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
ready /health
mkdir -p config cache media
export JELLYFIN_CONFIG_DIR="$HOME/config" JELLYFIN_DATA_DIR="$HOME/data" JELLYFIN_LOG_DIR="$HOME/log" JELLYFIN_CACHE_DIR="$HOME/cache" JELLYFIN_NETWORK__InternalHttpPort="$SERVER_PORT"
if [ ! -s config/network.xml ]; then
 printf '<NetworkConfiguration><InternalHttpPort>%s</InternalHttpPort><PublicHttpPort>%s</PublicHttpPort><EnableUPnP>false</EnableUPnP></NetworkConfiguration>' "$SERVER_PORT" "$SERVER_PORT" >config/network.xml
else
 sed -i -E "s|<(InternalHttpPort)>[0-9]+</InternalHttpPort>|<InternalHttpPort>$SERVER_PORT</InternalHttpPort>|" config/network.xml
fi
exec /jellyfin/jellyfin --ffmpeg /usr/lib/jellyfin-ffmpeg/ffmpeg
