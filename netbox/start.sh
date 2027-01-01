#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
ready() {
  (while ! curl -fsS --max-time 3 "http://127.0.0.1:$SERVER_PORT$1" >/dev/null 2>"$TMPDIR/probe.log"; do sleep 2; done; echo "ViLo ready") &
}
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
ready /login/
mkdir -p media
for k in secret pepper; do
 if [ ! -s "$k" ]; then python -c "import secrets; print(secrets.token_hex(32))" > "$k"; fi
done
export ALLOWED_HOSTS="*" REDIS_CACHE_HOST="$REDIS_HOST" REDIS_CACHE_PASSWORD="$REDIS_PASSWORD"
export SECRET_KEY="$(cat secret)" API_TOKEN_PEPPER_1="$(cat pepper)" MEDIA_ROOT="$HOME/media" GRANIAN_PORT="$SERVER_PORT" GRANIAN_WORKERS=1 SUPERUSER_NAME=admin SUPERUSER_EMAIL="$ADMIN_EMAIL" SUPERUSER_PASSWORD="$SERVICE_PASSWORD" SKIP_SUPERUSER=false
cd /opt/netbox/netbox
exec /opt/netbox/docker-entrypoint.sh /opt/netbox/launch-netbox.sh
