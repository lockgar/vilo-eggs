#!/bin/sh
set -eu
umask 077
fail() { echo "Vaultwarden: $1" >&2; exit 1; }
[ "$(id -u)" != 0 ] || fail 'Non-root UID required'
case ${SERVER_PORT:-} in ''|0*|*[!0-9]*) fail 'Invalid SERVER_PORT';; esac
[ "$SERVER_PORT" -ge 1024 ] && [ "$SERVER_PORT" -le 65535 ] || fail 'Invalid SERVER_PORT'
printf '%s\n' "${DOMAIN:-}" | grep -Eq '^https://[a-zA-Z0-9][a-zA-Z0-9.-]*(:[0-9]{1,5})?$' || fail 'Set DOMAIN to https://hostname without a trailing slash'
export ROCKET_ADDRESS=0.0.0.0 ROCKET_PORT="$SERVER_PORT"
export SIGNUPS_ALLOWED="${SIGNUPS_ALLOWED:-false}"
case $SIGNUPS_ALLOWED in true|false) ;; *) fail 'Invalid SIGNUPS_ALLOWED';; esac
for key in DATABASE_URL ADMIN_TOKEN SMTP_HOST SMTP_USERNAME SMTP_PASSWORD SMTP_FROM; do
    if [ -z "$(printenv "$key" || true)" ]; then unset "$key"; fi
done
case ${DATABASE_URL:-} in ''|mysql://*) ;; *) fail 'Use mysql:// or leave DATABASE_URL blank';; esac
case ${ADMIN_TOKEN:-} in ''|'$argon2id$'*) ;; *) fail 'Use an Argon2id ADMIN_TOKEN hash';; esac
if [ -z "${SMTP_HOST:-}" ]; then
    unset SMTP_PORT SMTP_SECURITY SMTP_USERNAME SMTP_PASSWORD SMTP_FROM
else
    [ -n "${SMTP_FROM:-}" ] || fail 'SMTP_FROM required'
fi
export TMPDIR="$DATA_FOLDER/tmp"
mkdir -p "$TMPDIR"
[ -w "$DATA_FOLDER" ] || fail 'Data directory unavailable'
if [ -f "$DATA_FOLDER/config.json" ]; then echo 'Warning: admin config.json can override panel settings'; fi
exec /vaultwarden
