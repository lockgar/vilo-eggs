# ViLo · Adminer

[Egg JSON](egg-adminer.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/adminer.yml)

## HU

Külső adatbázis szükséges. A belépésnél az adatbázis elérhető címét add meg. Csak elkülönített adminhálózaton teszteld. A beépített PHP-szervert használja.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Connect to an existing database by its reachable hostname. Test only on an isolated admin network. Uses the PHP development server.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-adminer:test-1
```
