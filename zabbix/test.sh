pw=$(openssl rand -hex 16)
docker network create testnet
docker run -d --name db --network testnet -e MYSQL_RANDOM_ROOT_PASSWORD=yes -e MYSQL_DATABASE=zabbix -e MYSQL_USER=zabbix -e MYSQL_PASSWORD="$pw" mysql:8.0 --skip-log-bin --character-set-server=utf8mb4 --collation-server=utf8mb4_bin
args+=(--network testnet -e DB_HOST=db -e DB_NAME=zabbix -e DB_USER=zabbix -e DB_PASSWORD="$pw")
until docker exec db mysql -h127.0.0.1 -uzabbix -p"$pw" -e "SELECT 1"; do sleep 2; done
docker run --rm --entrypoint sh "$IMAGE" -c 'for f in schema images data; do zcat /usr/share/zabbix-server-mysql/$f.sql.gz || cat /usr/share/zabbix-server-mysql/$f.sql; done' | docker exec -i db mysql -uzabbix -p"$pw" zabbix
