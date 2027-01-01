# Technitium DNS

## HU

DNS-zónák és rekordok kezelése. Importáld az egg-technitium-dns.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

A webes adminfelületen ellenőrizd a DNS figyelési címét, és rendelj hozzá külön TCP és UDP portot (5353). A rekurzió tiltva indul.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-technitium-dns.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Verify DNS binding in the web UI and allocate TCP and UDP 5353 separately. Recursion defaults to denied.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
