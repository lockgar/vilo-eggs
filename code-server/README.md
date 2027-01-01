# ViLo · code-server

[Egg JSON](egg-code-server.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/code-server.yml)

## HU

A PASSWORD változóba legalább 24 karakteres egyedi jelszó kell. Csak megbízható felhasználóknak adj hozzáférést. A terminál a konténerben parancsokat futtathat. A proxy továbbítsa a WebSocket kapcsolatot is. Munkamappa a workspace.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Use a unique PASSWORD of at least 24 characters. Trusted users only. The terminal runs container commands. Enable WebSocket proxying. Files live in workspace.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-code-server:test-1
```
