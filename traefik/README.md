# Traefik

## HU

Fordított proxy fájlból olvasott szabályokkal. Importáld az egg-traefik.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT.

A rules mappába tegyél dinamikus YAML szabályokat a web belépési ponthoz. Állapotpróba a /ping útvonalon. Nincs Docker socket.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-traefik.json and allocate a primary port above 1023. Configure SERVER_PORT.

Put dynamic YAML rules for entrypoint web in rules. Check /ping. No Docker socket.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
