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
ready /api/health
if [ ! -s secret ]; then od -An -N32 -tx1 /dev/urandom | tr -d ' \n' > secret; fi
secret=$(cat secret)
export NEXT_PRIVATE_DATABASE_URL="$DATABASE_URL" NEXT_PRIVATE_DIRECT_DATABASE_URL="$DATABASE_URL" NEXT_PUBLIC_WEBAPP_URL="$APP_URL" NEXTAUTH_URL="$APP_URL" PORT="$SERVER_PORT" HOSTNAME=0.0.0.0
export NEXTAUTH_SECRET="$secret" NEXT_PRIVATE_ENCRYPTION_KEY="$(printf %s "$secret-a" | sha256sum | cut -c1-32)" NEXT_PRIVATE_ENCRYPTION_SECONDARY_KEY="$(printf %s "$secret-b" | sha256sum | cut -c1-32)"
cd /app/apps/remix
exec sh start.sh
