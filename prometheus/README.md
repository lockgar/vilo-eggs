# ViLo · Prometheus

[Egg JSON](egg-prometheus.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/prometheus.yml)

## HU

Az első indítás létrehozza a prometheus.yml fájlt saját mérési célponttal. Szerkeszd, majd indítsd újra. Portváltáskor frissítsd a célpontot is. Adatok a data mappában.

Kísérleti linux/amd64 Egg. Admin → Nests → Import Egg. Válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd a port elérését. Használj hitelesített HTTPS proxyt. A Wings-teszt még hátravan.

## EN

Edit prometheus.yml after first start. Update the self target after port changes. Restart to apply. Storage is in data.

Experimental linux/amd64. Import under Admin → Nests. Select Skip Egg Install Script and a port above 1024. Restrict network access before starting. Use an authenticated HTTPS proxy. Wings testing is pending.

## Mentés / Backup

Leállítás után mentsd a teljes /home/container könyvtárat, a beállításokat és az image azonosítóját. Ezeket együtt állítsd vissza.

Stop the server and back up /home/container, settings and image digest. Restore together.

```sh
docker pull ghcr.io/lockgar/vilo-prometheus:test-1
```
