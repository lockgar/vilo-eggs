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
export SECRET_KEY_BASE="$secret" RAILS_SERVE_STATIC_FILES=true RAILS_LOG_TO_STDOUT=true RAILS_ENV=production ELASTICSEARCH_ENABLED=false
mkdir -p tmp log storage
cd /opt/zammad
if [ ! -f "$HOME/seeded" ]; then
 bundle exec rake db:migrate db:seed
 touch "$HOME/seeded"
else
 bundle exec rake db:migrate
fi
bundle exec script/background-worker.rb start &
worker=$!
bundle exec script/websocket-server.rb -b 0.0.0.0 -p 6042 start &
ws=$!
bundle exec puma -b "tcp://0.0.0.0:$SERVER_PORT" -e production &
web=$!
trap 'kill "$web" "$worker" "$ws" 2>/dev/null || true; wait; exit 0' TERM INT
while kill -0 "$web" "$worker" "$ws"; do sleep 2; done
exit 1
