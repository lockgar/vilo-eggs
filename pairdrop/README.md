# ViLo · pairdrop

[Egg JSON](egg-pairdrop.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/pairdrop.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

HTTPS és WebSocket továbbítás szükséges. Két böngészőből próbáld ki az átvitelt. TURN nincs beállítva.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Use HTTPS and WebSocket forwarding. Test transfers with two browsers. No TURN configured.

```sh
docker pull ghcr.io/lockgar/vilo-pairdrop:test-1
```
