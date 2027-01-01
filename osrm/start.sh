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
: "${PBF_URL:=https://download.geofabrik.de/europe/hungary-latest.osm.pbf}"
if [ -e region ] && [ "$(cat region)" != "$PBF_URL" ]; then echo "Use a fresh volume for a new region"; exit 1; fi
if [ ! -e map.osm.pbf ]; then
 printf '%s' "$PBF_URL" > region
 curl --proto '=https' --proto-redir '=https' -fL --retry 3 "$PBF_URL" -o map.part
 mv map.part map.osm.pbf
fi
if [ ! -f prepared ]; then
 osrm-extract -t 2 -p /opt/car.lua map.osm.pbf
 osrm-partition -t 2 map.osrm
 osrm-customize -t 2 map.osrm
 touch prepared
fi
ready /nearest/v1/driving/7.42,43.73
exec osrm-routed --algorithm mld --port "$SERVER_PORT" -t 2 map.osrm
