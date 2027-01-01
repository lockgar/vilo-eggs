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
mkdir -p /tmp/nginx/cache data/logrotate data/logs data/nginx/custom data/custom_ssl certs /tmp/nginx
touch data/ip_ranges.conf
awk '/^nameserver / {print "resolver " $2 ";"; exit}' /etc/resolv.conf > data/resolvers.conf
for dir in proxy_host redirection_host stream dead_host default_host temp; do mkdir -p "data/nginx/$dir"; done
cat > data/nginx/custom/http.conf <<CONF
server {
 listen $SERVER_PORT;
 set \$server "127.0.0.1";
 root /app/frontend;
 location / { try_files \$uri /index.html; }
 location /api/ { proxy_pass http://127.0.0.1:3000/; proxy_set_header Host \$host; }
}
CONF
cd /app
node index.js &
backend=$!
nginx &
web=$!
trap 'kill "$web" "$backend" || true; wait; exit 0' TERM INT
ready /api/
while kill -0 "$web" && kill -0 "$backend"; do sleep 2; done
exit 1
