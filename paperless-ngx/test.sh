path=/
args+=(-e APP_URL=http://127.0.0.1:8080)
docker network create testnet
args+=(--network testnet)
docker run -d --name cache --network testnet redis:7-alpine
args+=(-e REDIS_URL=redis://cache:6379/0)
