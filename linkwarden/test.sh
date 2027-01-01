path=/
args+=(-e APP_URL=http://127.0.0.1:8080)
args+=(-e SERVICE_PASSWORD="$(openssl rand -hex 32)")
pw=$(openssl rand -hex 18)
for image in postgres:16 redis:7-alpine; do
  docker pull "$image" || { sleep 5; docker pull "$image"; } || { sleep 10; docker pull "$image"; }
done
docker network create testnet
docker run -d --name db --network testnet -e POSTGRES_DB=app -e POSTGRES_USER=app -e POSTGRES_PASSWORD="$pw" postgres:16
docker run -d --name cache --network testnet redis:7-alpine redis-server --requirepass "$pw"
args+=(--network testnet -e DB_HOST=db -e DB_USER=app -e DB_NAME=app -e DB_PASSWORD="$pw" -e REDIS_HOST=cache -e REDIS_PASSWORD="$pw" -e ADMIN_EMAIL=admin@example.org)
until docker exec db pg_isready -U app -d app; do sleep 2; done
sleep 4
