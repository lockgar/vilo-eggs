#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
[ "${#SERVICE_PASSWORD}" -ge 24 ] || exit 1
(until MYSQL_PWD="$SERVICE_PASSWORD" mariadb --no-defaults -h127.0.0.1 -P"$SERVER_PORT" -uapp app -e "SELECT 1" >/dev/null 2>&1; do sleep 1; done; echo 'ViLo ready') &
case "$SERVICE_PASSWORD" in *[!A-Za-z0-9_-]*) echo "Use letters, digits, underscore or hyphen"; exit 1;; esac
mkdir -p db
if [ ! -e db/mysql ]; then
 mariadb-install-db --no-defaults --datadir="$HOME/db" --auth-root-authentication-method=normal --skip-test-db
fi
if [ ! -e db/.initialized ]; then
 cat > "$TMPDIR/init.sql" <<SQL
DELETE FROM mysql.global_priv WHERE User='' OR (User='root' AND Host!='localhost');
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '$SERVICE_PASSWORD';
CREATE DATABASE IF NOT EXISTS app;
CREATE USER IF NOT EXISTS 'app'@'%' IDENTIFIED BY '$SERVICE_PASSWORD';
GRANT ALL ON app.* TO 'app'@'%';
SQL
 mariadbd --no-defaults --datadir="$HOME/db" --socket="$TMPDIR/mysqld.sock" --pid-file="$TMPDIR/mysql.pid" --skip-networking --init-file="$TMPDIR/init.sql" &
 pid=$!
 until MYSQL_PWD="$SERVICE_PASSWORD" mariadb --no-defaults --socket="$TMPDIR/mysqld.sock" -uroot -e "SELECT 1" >/dev/null 2>&1; do kill -0 "$pid"; sleep 1; done
 kill "$pid"; wait "$pid"
 rm "$TMPDIR/init.sql"
 touch db/.initialized
fi
exec mariadbd --no-defaults --datadir="$HOME/db" --bind-address=0.0.0.0 --port="$SERVER_PORT" --socket="$TMPDIR/mysqld.sock" --pid-file="$TMPDIR/mysql.pid"
