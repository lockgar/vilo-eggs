# ViLo · Swagger UI

[Egg JSON](egg-swagger-ui.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/swagger-ui.yml)

## HU

Az openapi.json fájlt cseréld a sajátodra és indítsd újra a szervert. A web könyvtár automatikusan újragenerálódik. Ne tegyél titkokat a specifikációba.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Replace openapi.json and restart. The web directory is generated. Keep secrets out of the specification.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-swagger-ui:test-1
```
