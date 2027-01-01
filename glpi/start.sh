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
mkdir -p config files marketplace logs
export GLPI_CONFIG_DIR="$HOME/config" GLPI_VAR_DIR="$HOME/files" GLPI_LOG_DIR="$HOME/logs" GLPI_MARKETPLACE_DIR="$HOME/marketplace"
cd /var/www/glpi
/opt/glpi/entrypoint/init-volumes-directories.sh
if [ ! -f "$GLPI_CONFIG_DIR/config_db.php" ]; then
 php bin/console db:install --no-interaction --db-host="$DB_HOST" --db-name="$DB_DATABASE" --db-user="$DB_USERNAME" --db-password="$DB_PASSWORD"
fi
cat > "$TMPDIR/router.php" <<'PHP'
<?php
$root=realpath($_SERVER["DOCUMENT_ROOT"]);
$file=realpath($root.rawurldecode(parse_url($_SERVER["REQUEST_URI"], PHP_URL_PATH)));
if ($file && strpos($file,$root."/")===0 && is_file($file) && !preg_match("/\\.php$/i",$file)) return false;
require $root."/index.php";
PHP
exec php -d session.save_path="$TMPDIR" -S "0.0.0.0:$SERVER_PORT" -t public "$TMPDIR/router.php"
