#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
(until REDISCLI_AUTH="$SERVICE_PASSWORD" VALKEYCLI_AUTH="$SERVICE_PASSWORD" valkey-cli -p "$SERVER_PORT" ping 2>/dev/null | grep -q PONG; do sleep 1; done; echo 'ViLo ready') &
case "$SERVICE_PASSWORD" in *[!A-Za-z0-9_-]*) echo "Use letters, digits, underscore or hyphen"; exit 1;; esac
printf 'requirepass %s\n' "$SERVICE_PASSWORD" > tmp/auth.conf
exec valkey-server tmp/auth.conf --port "$SERVER_PORT" --dir "$HOME" --appendonly yes
