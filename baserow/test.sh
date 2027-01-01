path=/
args+=(-e APP_URL=http://127.0.0.1:8080)
docker network create testnet
args+=(--network testnet)
pw=$(openssl rand -hex 18)
docker run -d --name db --network testnet -e POSTGRES_DB=app -e POSTGRES_USER=app -e POSTGRES_PASSWORD="$pw" postgres:16
until docker exec db pg_isready -U app -d app; do sleep 2; done
args+=(-e DATABASE_URL="postgresql://app:$pw@db:5432/app")
docker run -d --name cache --network testnet redis:7-alpine
args+=(-e REDIS_URL=redis://cache:6379/0)
