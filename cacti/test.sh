pw=$(openssl rand -hex 16)
docker network create testnet
docker run -d --name db --network testnet -e MARIADB_RANDOM_ROOT_PASSWORD=yes -e MARIADB_DATABASE=cacti -e MARIADB_USER=cacti -e MARIADB_PASSWORD="$pw" mariadb:11
args+=(--network testnet -e DB_HOST=db -e DB_NAME=cacti -e DB_USER=cacti -e DB_PASSWORD="$pw")
until docker exec db healthcheck.sh --connect --innodb_initialized; do sleep 2; done
docker run --rm --entrypoint cat "$IMAGE" /opt/cacti/cacti.sql | docker exec -i db mariadb -ucacti -p"$pw" cacti
