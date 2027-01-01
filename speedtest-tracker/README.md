# ViLo · speedtest-tracker

[Egg JSON](egg-speedtest-tracker.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/speedtest-tracker.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

APP_URL szükséges. SQLite, állandó key fájl és www könyvtár. A tényleges sávszélességmérés és időzítés külön ellenőrzendő.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Set APP_URL. Keep SQLite, key and www. Verify bandwidth measurements and schedule separately.

```sh
docker pull ghcr.io/lockgar/vilo-speedtest-tracker:test-1
```

A beépített PHP-szerver tesztelésre való. Verzióváltáskor a www könyvtárat külön frissíteni kell.

The embedded PHP server is for testing. Upgrade the persistent www directory separately when changing versions.
