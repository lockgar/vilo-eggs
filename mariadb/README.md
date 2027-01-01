# MariaDB

## HU

SQL-kiszolgáló saját alkalmazásfiókkal. Importáld az egg-mariadb.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Az app felhasználó az app adatbázist éri el. Az első indítás után SQL-ben cserélj jelszót.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-mariadb.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

User app accesses database app. Change existing credentials in SQL.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
