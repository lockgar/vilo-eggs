# Grafana Loki

## HU

Központi naplótároló Grafanához. Importáld az egg-loki.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT.

A Grafanában Loki adatforrásként add hozzá a belső HTTP-címet. A végpontot hitelesítő proxyval védd.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-loki.json and allocate a primary port above 1023. Configure SERVER_PORT.

Use the internal HTTP URL in Grafana. Require authentication at the proxy.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
