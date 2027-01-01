# ViLo · Typesense

[Egg JSON](egg-typesense.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/typesense.yml)

## HU

A TYPESENSE_API_KEY legalább 24 karakteres adminisztrátori kulcs legyen. Klienshez külön keresőkulcsot használj. Az indexek helye a data könyvtár.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Set TYPESENSE_API_KEY to a unique admin key of at least 24 characters. Issue a separate search key for clients. Indexes live in data.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-typesense:test-1
```
