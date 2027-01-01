args+=(-e APP_URL=http://127.0.0.1:8080)
pw=$(openssl rand -hex 16)
docker network create testnet
docker run -d --name db --network testnet -e MARIADB_RANDOM_ROOT_PASSWORD=yes -e MARIADB_DATABASE=bookstack -e MARIADB_USERNAME=bookstack -e MARIADB_PASSWORD="$pw" mariadb:11
args+=(--network testnet -e DB_HOST=db -e DB_DATABASE=bookstack -e DB_USERNAME=bookstack -e DB_PASSWORD="$pw")
until docker exec db healthcheck.sh --connect --innodb_initialized; do sleep 2; done

