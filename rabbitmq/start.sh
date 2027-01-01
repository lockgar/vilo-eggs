#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
(until curl -fsS -u "app:$SERVICE_PASSWORD" http://127.0.0.1:15672/api/overview >/dev/null 2>&1; do sleep 1; done; echo 'ViLo ready') &
case "$SERVICE_PASSWORD" in *[!A-Za-z0-9_-]*) echo "Use letters, digits, underscore or hyphen"; exit 1;; esac
export RABBITMQ_NODENAME=rabbit@localhost RABBITMQ_MNESIA_BASE="$HOME/db" RABBITMQ_LOGS=- RABBITMQ_PID_FILE="$HOME/rabbit.pid" RABBITMQ_CONFIG_FILE="$TMPDIR/rabbitmq" RABBITMQ_DEFAULT_USER=app RABBITMQ_DEFAULT_PASS="$SERVICE_PASSWORD" RABBITMQ_PLUGINS_EXPAND_DIR="$TMPDIR/plugins"
printf 'listeners.tcp.default = %s\nmanagement.tcp.port = 15672\n' "$SERVER_PORT" > tmp/rabbitmq.conf
exec rabbitmq-server
