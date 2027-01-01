# Headscale

## HU

Saját vezérlőszerver Tailscale-kliensekhez. Importáld az egg-headscale.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, APP_URL.

Az APP_URL legyen a HTTPS proxy címe. Az állapot SQLite-ban van. Biztosíts kimenő kapcsolatot a DERP-listához.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-headscale.json and allocate a primary port above 1023. Configure SERVER_PORT, APP_URL.

Set APP_URL to the HTTPS proxy URL. State is in SQLite. Allow outbound DERP map access.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
