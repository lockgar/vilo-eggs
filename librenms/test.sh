path=/
path=/
args+=(-e APP_URL=http://127.0.0.1:8080)
docker network create testnet

pw=$(openssl rand -hex 18)
docker run -d --name db --network testnet -e MARIADB_RANDOM_ROOT_PASSWORD=yes -e MARIADB_DATABASE=app -e MARIADB_USER=app -e MARIADB_PASSWORD="$pw" mariadb:11
args+=(--network testnet -e DB_HOST=db -e DB_NAME=app -e DB_USER=app -e DB_PASSWORD="$pw")
until docker exec db healthcheck.sh --connect --innodb_initialized; do sleep 2; done


