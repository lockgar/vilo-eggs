# PostgreSQL

## HU

Relációs adatbázis UTF-8 kódolással. Importáld az egg-postgresql.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Az app adatbázist a postgres rendszergazda hozza létre. Alkalmazásonként adj külön, korlátozott szerepkört. A jelszót később SQL-ben módosítsd.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-postgresql.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Database app, administrator postgres. Create limited application roles and rotate passwords in SQL.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
