# ViLo · filebrowser

[Egg JSON](egg-filebrowser.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/filebrowser.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

A files könyvtárat kezeli. Korlátozd a konzol elérését az első indítás előtt, és azonnal cseréld a kezdeti jelszót. Mentsd a filebrowser.db fájlt is.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Serves files/. Restrict console access before first boot and immediately rotate the initial password. Include filebrowser.db in backups.

```sh
docker pull ghcr.io/lockgar/vilo-filebrowser:test-1
```
