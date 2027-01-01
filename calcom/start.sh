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
if [ ! -s secret ]; then od -An -N32 -tx1 /dev/urandom | tr -d ' \n' > secret; fi
secret=$(cat secret)
export NEXT_PUBLIC_WEBAPP_URL="$APP_URL" NEXTAUTH_URL="$APP_URL/api/auth" NEXTAUTH_SECRET="$secret" CALENDSO_ENCRYPTION_KEY="$(echo "$secret" | cut -c1-32)" PORT="$SERVER_PORT" DATABASE_DIRECT_URL="$DATABASE_URL" NEXT_TELEMETRY_DISABLED=1
mkdir -p next-cache
cd /calcom
npx --no-install prisma migrate deploy --schema packages/prisma/schema.prisma
exec node node_modules/next/dist/bin/next start apps/web -H 0.0.0.0 -p "$SERVER_PORT"
