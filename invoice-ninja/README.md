# ViLo · Invoice Ninja

[Egg JSON](egg-invoice-ninja.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/invoice-ninja.yml)

## HU

APP_URL és külön MariaDB szükséges. A key és a www mentendő. Tesztkiszolgáló, kézi www frissítés. PDF, ütemezés, levelezés és magyar számlázási megfelelőség nincs ellenőrizve.

Kísérleti linux/amd64. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt korlátozd az elérést. Használj HTTPS proxyt. Az APP_URL végére ne tegyél perjelet. A külső adatbázis legyen külön tesztpéldány, az indítás automatikus migrációt végezhet. Titkokat csak a saját szervereden adj meg. A valódi Wings-teszt még hátravan.

## EN

Provide APP_URL and MariaDB. Preserve key and www. PHP test server, manual upgrades. PDF, scheduler, email and local compliance unverified.

Experimental linux/amd64. Use Admin → Nests → Import Egg, a port above 1024 and Skip Egg Install Script. Restrict access before first boot and use HTTPS. Omit the trailing slash from APP_URL. Use dedicated test databases, startup may run migrations. Wings validation pending.

## Mentés / Backup

Állítsd le az alkalmazást, mentsd a teljes /home/container könyvtárat, a panelbeállításokat és a külső adatbázist. Azonos verzióval állítsd vissza.

Stop the app, back up /home/container, settings and external DB, then restore with the matching image.

```sh
docker pull ghcr.io/lockgar/vilo-invoice-ninja:test-1
```
