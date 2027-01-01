#!/bin/bash
set -euo pipefail
app=$1
data=$(mktemp -d)
sudo chown 2022:2022 "$data"
args=()
path=/
if [[ -f $app/test.sh ]]; then source "$app/test.sh"; fi
trap 'docker logs app || true' ERR
for pass in 1 2; do
 docker run -d --name app --user 2022:2022 --read-only --tmpfs /tmp --cap-drop ALL --security-opt no-new-privileges -v "$data:/home/container" -e SERVER_PORT=8080 "${args[@]}" "$IMAGE"
 for i in {1..120}; do
   if docker logs app 2>&1 | grep -q 'ViLo ready'; then break; fi
   [[ $(docker inspect -f '{{.State.Running}}' app) == true ]] || break
   sleep 2
 done
 docker logs app 2>&1 | grep 'ViLo ready'
 client() { docker exec app sh -c 'REDISCLI_AUTH="$SERVICE_PASSWORD" VALKEYCLI_AUTH="$SERVICE_PASSWORD" valkey-cli -p 8080 "$@"' sh "$@"; }
 test "$(docker exec app valkey-cli -p 8080 ping 2>&1 | grep -c NOAUTH)" -ge 1
 if [ "$pass" = 1 ]; then
  client set probe 731 | grep OK
  client save | grep OK
 else
  test "$(client get probe)" = 731
 fi
 docker stop -t 60 app
 test "$(docker inspect -f '{{.State.ExitCode}}' app)" != 137
 docker rm -v app
done
