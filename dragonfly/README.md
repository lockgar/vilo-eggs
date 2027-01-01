# Dragonfly

## HU

Redis-kompatibilis gyorsítótár pillanatképekkel. Importáld az egg-dragonfly.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Két feldolgozószállal indul. Szabályosan állítsd le, hogy elkészülhessen a pillanatkép.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-dragonfly.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Two threads. Stop gracefully to allow a snapshot.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
