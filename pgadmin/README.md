# pgAdmin 4

## HU

PostgreSQL adatbázisok webes kezelése. Importáld az egg-pgadmin.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD, ADMIN_EMAIL. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Az első indításkor megadott e-maillel lépj be, majd a szerver hálózati címével add hozzá a PostgreSQL-t.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-pgadmin.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD, ADMIN_EMAIL. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Sign in with the initial email and register the PostgreSQL network address.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
