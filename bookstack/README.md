# ViLo · bookstack

[Egg JSON](egg-bookstack.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/bookstack.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

APP_URL és üres külső MariaDB szükséges. Az első indítás migrál. Cseréld le a kezdeti adminjelszót. Mentsd az adatbázist, a key fájlt és a www könyvtárat együtt.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Set APP_URL and provide an empty external MariaDB database. Startup runs migrations. Rotate initial admin credentials. Back up the DB, key and www together.

```sh
docker pull ghcr.io/lockgar/vilo-bookstack:test-1
```

A beépített PHP-szerver tesztelésre való. Verzióváltáskor a www könyvtárat külön frissíteni kell.

The embedded PHP server is for testing. Upgrade the persistent www directory separately when changing versions.
