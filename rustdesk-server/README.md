# ViLo · rustdesk-server

[Egg JSON](egg-rustdesk-server.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/rustdesk-server.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

RELAY_HOST legyen a szerver publikus neve port nélkül. Elsődleges port 21116. Foglald le a 21115–21119 TCP és 21116 UDP portokat. A kliensnek csak az id_ed25519.pub tartalmát add át.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Set RELAY_HOST to the public hostname without port. Primary port 21116. Allocate TCP 21115–21119 and UDP 21116. Share only id_ed25519.pub with clients.

```sh
docker pull ghcr.io/lockgar/vilo-rustdesk-server:test-1
```
