# CloudBeaver

## HU

Webes SQL-szerkesztő több adatforráshoz. Importáld az egg-cloudbeaver.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT.

Zárt hálózaton fejezd be a webes beállítást. A workspace mappa a kapcsolati adatokat is tartalmazhatja.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-cloudbeaver.json and allocate a primary port above 1023. Configure SERVER_PORT.

Complete private web setup. Protect the workspace containing connection settings.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
