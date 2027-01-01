# Valkey

## HU

Memóriabeli kulcs-érték tároló AOF naplóval. Importáld az egg-valkey.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

A kliensben állíts be jelszavas hitelesítést. Az AOF fájloknak hagyj helyet a lemezen.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-valkey.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Configure client authentication and allow disk space for AOF.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
