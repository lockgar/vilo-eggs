# SmokePing

## HU

Válaszidők mérése és grafikonok készítése. Importáld az egg-smokeping.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT.

A kezdő Curl próba a helyi webkiszolgálót méri. Adj hozzá saját HTTP-célpontot. ICMP nincs beállítva.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-smokeping.json and allocate a primary port above 1023. Configure SERVER_PORT.

The initial Curl probe targets localhost. Configure your own HTTP targets. No ICMP probe.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
