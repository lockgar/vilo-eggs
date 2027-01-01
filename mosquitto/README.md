# Eclipse Mosquitto

## HU

MQTT üzenetközvetítő tartós tárolással. Importáld az egg-mosquitto.json fájlt, és válassz 1024 feletti elsődleges portot.

Állítsd be ezeket a változókat — SERVER_PORT, SERVICE_PASSWORD. A SERVICE_PASSWORD legyen egyedi, 32 véletlen betűből és számjegyből álló jelszó.

Az MQTT kliens felhasználóneve app. A megtartott üzenetekhez használd a retain jelzőt.

Először privát hálózaton teszteld. Frissítés előtt leállított állapotban mentsd a /home/container tartalmát és a kapcsolódó adatbázisokat.

## EN

Import egg-mosquitto.json and allocate a primary port above 1023. Configure SERVER_PORT, SERVICE_PASSWORD. Use 32 random alphanumeric characters for SERVICE_PASSWORD.

Use MQTT user app and the retain flag for retained messages.

Test on a private network. Stop the service and back up /home/container and any external databases before upgrades.
