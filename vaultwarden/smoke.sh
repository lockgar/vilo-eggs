#!/bin/bash
set -euo pipefail
image=${1:?image}
dir=$(mktemp -d)
name=vilo-vault-$$
trap 'docker rm -fv "$name" >/dev/null 2>&1 || true; docker run --rm --user 2022:2022 -v "$dir:/work" --entrypoint rm "$image" -rf /work/data; rm -rf "$dir"' EXIT
chmod 777 "$dir"
args=(--read-only --user 2022:2022 --cap-drop ALL --security-opt=no-new-privileges -v "$dir:/home/container" -e SERVER_PORT=8765 -e DATABASE_URL= -e ADMIN_TOKEN= -e SMTP_HOST=)
if docker run --rm "${args[@]}" -e DOMAIN=http://example.org "$image" >"$dir/rejected" 2>&1; then exit 1; fi
grep -q 'Set DOMAIN' "$dir/rejected"
for pass in 1 2; do
    docker run -d --name "$name" "${args[@]}" -e DOMAIN=https://vault.example.org "$image"
    for i in {1..30}; do
        docker exec "$name" curl -fsS http://127.0.0.1:8765/alive >/dev/null 2>&1 && break
        sleep 1
    done
    docker logs "$name" 2>&1 | tee "$dir/log"
    grep -F 'Rocket has launched' "$dir/log"
    docker exec "$name" curl -fsS http://127.0.0.1:8765/alive
    docker exec "$name" curl -fsS http://127.0.0.1:8765/ >/dev/null
    docker exec "$name" test -s data/db.sqlite3
    docker exec "$name" sha256sum data/rsa_key.pem >"$dir/key$pass"
    docker stop -t 25 "$name"
    test "$(docker inspect -f '{{.State.ExitCode}}' "$name")" = 0
    docker rm -v "$name"
done
cmp "$dir/key1" "$dir/key2"
