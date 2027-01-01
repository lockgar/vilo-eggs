# LibreNMS

## HU

Hálózatfelügyeleti webfelület MariaDB háttérrel. Importáld az egg-librenms.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, DB_HOST, DB_NAME, DB_USER, DB_PASSWORD.

Külön MariaDB szükséges migrációs jogosultsággal. A PHP beépített szervere tesztelésre való. Az eszközök lekérdezését külön ellenőrizd.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-librenms.json and allocate a primary port above 1023. Configure SERVER_PORT, DB_HOST, DB_NAME, DB_USER, DB_PASSWORD.

Provide MariaDB with migration privileges. Built-in PHP server for testing only. Verify device polling separately.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
