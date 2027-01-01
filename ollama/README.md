# ViLo · Ollama

[Egg JSON](egg-ollama.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/ollama.yml)

## HU

Modell nélkül indul. Csak belső hálózatról engedélyezd az API-t. A /api/tags végponton látszanak a modellek. A models mappa mérete, a RAM-igény és a sebesség a modelltől függ. GPU nincs tesztelve.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Starts without models. Private API only. List models at /api/tags. Storage in models, memory and performance depend on your model. GPU untested.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-ollama:test-1
```
