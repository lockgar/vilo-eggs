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
mkdir -p archives
export PORT="$SERVER_PORT" NEXTAUTH_SECRET="$SERVICE_PASSWORD" NEXTAUTH_URL="$APP_URL/api/v1/auth" STORAGE_FOLDER="$HOME/archives" NEXT_PUBLIC_DISABLE_REGISTRATION=false
export DATABASE_URL="$(node -p '"postgresql://"+encodeURIComponent(process.env.DB_USER)+":"+encodeURIComponent(process.env.DB_PASSWORD)+"@"+process.env.DB_HOST+":5432/"+encodeURIComponent(process.env.DB_NAME)')"
cd /data
export PATH="/data/node_modules/.bin:$PATH"
prisma migrate deploy --schema=/data/packages/prisma/schema.prisma
exec concurrently -k "cd /data/apps/web && exec next start" "cd /data/apps/worker && exec tsx worker.ts"
