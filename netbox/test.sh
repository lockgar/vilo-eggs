path=/login/
args+=(-e SERVICE_PASSWORD="$(openssl rand -hex 32)")
pw=$(openssl rand -hex 18)
docker network create testnet
docker run -d --name db --network testnet -e POSTGRES_DB=app -e POSTGRES_USER=app -e POSTGRES_PASSWORD="$pw" postgres:16
docker run -d --name cache --network testnet redis:7-alpine redis-server --requirepass "$pw"
args+=(--network testnet -e DB_HOST=db -e DB_USER=app -e DB_NAME=app -e DB_PASSWORD="$pw" -e REDIS_HOST=cache -e REDIS_PASSWORD="$pw" -e ADMIN_EMAIL=admin@example.org)
