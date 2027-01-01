# ViLo · Qdrant

[Egg JSON](egg-qdrant.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/qdrant.yml)

## HU

Állíts be legalább 24 karakteres QDRANT__SERVICE__API_KEY értéket. A REST portot használd, a gRPC portot ne tedd közzé. Mentendő a storage és a snapshots mappa.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Set QDRANT__SERVICE__API_KEY to at least 24 characters. Use REST and keep gRPC private. Back up storage and snapshots.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-qdrant:test-1
```
