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
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
ready /
mkdir -p config
export DNS_SERVER_DOMAIN=ns.local DNS_SERVER_ADMIN_PASSWORD="$SERVICE_PASSWORD" DNS_SERVER_WEB_SERVICE_HTTP_PORT="$SERVER_PORT" DNS_SERVER_RECURSION=Deny DNS_SERVER_LOCAL_END_POINTS=0.0.0.0:5353
cd /opt/technitium/dns
exec dotnet DnsServerApp.dll "$HOME/config"
