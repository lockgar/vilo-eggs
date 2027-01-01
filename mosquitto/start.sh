#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
(until mosquitto_pub -p "$SERVER_PORT" -u app -P "$SERVICE_PASSWORD" -t vilo/ready -n 2>/dev/null; do sleep 1; done; echo 'ViLo ready') &
case "$SERVICE_PASSWORD" in *[!A-Za-z0-9_-]*) echo "Use letters, digits, underscore or hyphen"; exit 1;; esac
mkdir -p data
rm -f "$HOME/passwd.new"
mosquitto_passwd -b -c "$HOME/passwd.new" app "$SERVICE_PASSWORD"
mv "$HOME/passwd.new" "$HOME/passwd"
cat > tmp/mqtt.conf <<CONF
listener $SERVER_PORT
allow_anonymous false
password_file $HOME/passwd
persistence true
persistence_location $HOME/data/
log_dest stdout
CONF
exec mosquitto -c tmp/mqtt.conf
