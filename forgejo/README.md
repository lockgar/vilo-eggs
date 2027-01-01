# Forgejo

## HU

Git-tárolók és hibajegyek saját szerveren. Importáld az egg-forgejo.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT.

A telepítőben válaszd az SQLite-ot és hozd létre az admint. SSH és nyílt regisztráció alapból kikapcsolva.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-forgejo.json and allocate a primary port above 1023. Configure SERVER_PORT.

Choose SQLite and create the administrator in setup. SSH and registration disabled by default.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
