# ViLo · cacti

[Egg JSON](egg-cacti.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/cacti.yml) · [Image source](Dockerfile)

## Magyar

Kísérleti linux/amd64 változat. Ellenőrizd a CI eredményt és az image letöltését. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd az elérést. Használj HTTPS proxyt, cseréld le az alapjelszavakat.

Külön üres MariaDB adatbázisba importáld a /opt/cacti/cacti.sql fájlt. Töltsd ki a DB mezőket, majd futtasd a webes telepítőt. A poller ötpercenként indul.

## English

Experimental linux/amd64. Verify CI and image access first. Admin → Nests → Import Egg. Create a test server with a port above 1024 and Skip Egg Install Script. Restrict access before first start. Use HTTPS and replace default passwords.

Import /opt/cacti/cacti.sql into a dedicated empty MariaDB database. Set DB variables and finish the web installer. Poller interval is five minutes.

## Data / Adatok

www + MariaDB

Leállítás után mentsd a teljes /home/container könyvtárat és a külső adatbázist. Visszaállításhoz őrizd meg az image digestjét is.

Stop before backing up all of /home/container and any external database. Keep the image digest for rollback.

```sh
docker pull ghcr.io/lockgar/vilo-cacti:test-1
# Local build from repository root / Helyi build a repó gyökeréből
docker build -t ghcr.io/lockgar/vilo-cacti:test-1 cacti
```
