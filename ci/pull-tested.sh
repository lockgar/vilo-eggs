#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
app=${1:?Usage: bash ci/pull-tested.sh uptime-kuma}
digest=$(jq -er --arg app "$app" '.[$app] | select(type=="string")' tested-images.json)
[[ "$app" =~ ^[a-z0-9-]+$ && "$digest" =~ ^sha256:[0-9a-f]{64}$ ]]
ref="ghcr.io/lockgar/vilo-$app@$digest"
docker pull "$ref"
echo "$ref"
