pw=$(openssl rand -hex 16)
docker network create testnet
docker run -d --name db --network testnet -e MARIADB_RANDOM_ROOT_PASSWORD=yes -e MARIADB_DATABASE=zabbix -e MARIADB_USER=zabbix -e MARIADB_PASSWORD="$pw" mariadb:11
args+=(--network testnet -e DB_HOST=db -e DB_NAME=zabbix -e DB_USER=zabbix -e DB_PASSWORD="$pw")
until docker exec db healthcheck.sh --connect --innodb_initialized; do sleep 2; done
docker run --rm --entrypoint sh "$IMAGE" -c 'for f in schema images data; do zcat /usr/share/zabbix-server-mysql/$f.sql.gz || cat /usr/share/zabbix-server-mysql/$f.sql; done' | docker exec -i db mariadb -uzabbix -p"$pw" zabbix
