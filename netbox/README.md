# NetBox

## HU

IP-címek és hálózati eszközök nyilvántartása. Importáld az egg-netbox.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD, ADMIN_EMAIL, DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, REDIS_HOST, REDIS_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Külön PostgreSQL és Redis szükséges. A webes szolgáltatás mellé a háttérfeladatokhoz külön worker kell. Mentsd a media, secret és pepper fájlokat az adatbázissal együtt.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-netbox.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD, ADMIN_EMAIL, DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, REDIS_HOST, REDIS_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Requires PostgreSQL and Redis. Web service only, provision a separate worker for jobs. Back up media, secret and pepper with the database.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
