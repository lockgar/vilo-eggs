# ViLo · Paperless-ngx

[Egg JSON](egg-paperless-ngx.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/paperless-ngx.yml)

## HU

APP_URL és külön Redis-cím szükséges a REDIS_URL mezőben. Az admin létrehozásához a futó konténerben interaktív terminálban futtasd a /opt/vilo/run admin parancsot. A consume mappába tegyél próbadokumentumot. Az OCR nyelveit külön ellenőrizd.

Kísérleti linux/amd64. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt korlátozd az elérést. Használj HTTPS proxyt. Az APP_URL végére ne tegyél perjelet. A külső adatbázis legyen külön tesztpéldány, az indítás automatikus migrációt végezhet. Titkokat csak a saját szervereden adj meg. A valódi Wings-teszt még hátravan.

## EN

Set APP_URL and an isolated REDIS_URL. Run /opt/vilo/run admin in an interactive container terminal. Test consume and OCR with sample documents.

Experimental linux/amd64. Use Admin → Nests → Import Egg, a port above 1024 and Skip Egg Install Script. Restrict access before first boot and use HTTPS. Omit the trailing slash from APP_URL. Use dedicated test databases, startup may run migrations. Wings validation pending.

## Mentés / Backup

Állítsd le az alkalmazást, mentsd a teljes /home/container könyvtárat, a panelbeállításokat és a külső adatbázist. Azonos verzióval állítsd vissza.

Stop the app, back up /home/container, settings and external DB, then restore with the matching image.

```sh
docker pull ghcr.io/lockgar/vilo-paperless-ngx:test-1
```
