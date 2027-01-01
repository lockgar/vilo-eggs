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
ready /smokeping.cgi
mkdir -p data cache
if [ ! -f targets ]; then
cat > targets <<EOF2
*** Targets ***
probe = Curl
menu = ViLo
title = ViLo SmokePing
+ Local
menu = Local
title = HTTP
host = 127.0.0.1
EOF2
fi
cat > tmp/config <<CONF
*** General ***
owner = ViLo
contact = vilo@vilotech.hu
mailhost = localhost
sendmail = /bin/false
imgcache = $HOME/cache
imgurl = /cache
datadir = $HOME/data
piddir = $TMPDIR
cgiurl = http://127.0.0.1:$SERVER_PORT/smokeping.cgi
smokemail = /etc/smokeping/smokemail
tmail = /etc/smokeping/tmail
syslogfacility = local0
*** Database ***
step = 300
pings = 5
AVERAGE 0.5 1 1008
MIN 0.5 12 4320
MAX 0.5 12 4320
AVERAGE 0.5 12 4320
*** Presentation ***
template = /etc/smokeping/basepage.html
+ overview
width = 600
height = 50
range = 10h
+ detail
width = 600
height = 200
"Last 3 Hours" 3h
"Last 30 Hours" 30h
*** Probes ***
+ Curl
binary = /usr/bin/curl
urlformat = http://%host%:$SERVER_PORT/
@include $HOME/targets
CONF
cat > tmp/web.conf <<CONF
server.modules = ("mod_cgi","mod_alias")
server.document-root = "/srv/www"
server.port = $SERVER_PORT
server.upload-dirs = ("$TMPDIR")
index-file.names = ("smokeping.cgi")
alias.url = ("/cache/" => "$HOME/cache/", "/smokeping/" => "/usr/share/smokeping/www/")
cgi.assign = (".cgi" => "/usr/bin/perl")
CONF
smokeping --config="$TMPDIR/config" --nodaemon &
pid=$!
lighttpd -D -f tmp/web.conf &
web=$!
trap 'kill "$web" "$pid" || true; wait; exit 0' TERM INT
while kill -0 "$web" "$pid"; do sleep 2; done
exit 1
