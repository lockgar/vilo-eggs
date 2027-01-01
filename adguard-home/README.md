# AdGuard Home

## HU

DNS-szűrés webes szabálykezeléssel. Importáld az egg-adguard-home.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Az admin felület az elsődleges porton érhető el. Az admin fiókkal lépj be. DNS-hez külön 5353/TCP és UDP kiosztás kell. Korlátozd a klienseket.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-adguard-home.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Primary web port, user admin. Allocate TCP and UDP 5353 for DNS and restrict clients.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
