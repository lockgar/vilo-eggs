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
 if [ "$pass" = 1 ]; then
 docker exec app sh -c 'curl -fsS -u "app:$SERVICE_PASSWORD" -X PUT -H "Content-Type: application/json" -d "{\"durable\":true,\"auto_delete\":false,\"arguments\":{}}" http://127.0.0.1:15672/api/queues/%2F/test'
else
 docker exec app sh -c 'curl -fsS -u "app:$SERVICE_PASSWORD" http://127.0.0.1:15672/api/queues/%2F/test' >/dev/null
fi
 docker stop -t 60 app
 test "$(docker inspect -f '{{.State.ExitCode}}' app)" != 137
 docker rm -v app
done
