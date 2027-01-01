# ViLo · n8n

[Egg JSON](egg-n8n.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/n8n.yml)

## HU

APP_URL a publikus HTTPS cím. A .n8n mappát a secret fájllal együtt mentsd. Csak megbízható admin szerkeszthessen folyamatokat. Webhookokhoz a proxybeállításokat külön teszteld.

Kísérleti linux/amd64. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt korlátozd az elérést. Használj HTTPS proxyt. Az APP_URL végére ne tegyél perjelet. A külső adatbázis legyen külön tesztpéldány, az indítás automatikus migrációt végezhet. Titkokat csak a saját szervereden adj meg. A valódi Wings-teszt még hátravan.

## EN

Use APP_URL for the external HTTPS origin. Preserve .n8n and secret together. Trusted editors only. Verify proxy settings before using webhooks.

Experimental linux/amd64. Use Admin → Nests → Import Egg, a port above 1024 and Skip Egg Install Script. Restrict access before first boot and use HTTPS. Omit the trailing slash from APP_URL. Use dedicated test databases, startup may run migrations. Wings validation pending.

## Mentés / Backup

Állítsd le az alkalmazást, mentsd a teljes /home/container könyvtárat, a panelbeállításokat és a külső adatbázist. Azonos verzióval állítsd vissza.

Stop the app, back up /home/container, settings and external DB, then restore with the matching image.

```sh
docker pull ghcr.io/lockgar/vilo-n8n:test-1
```
