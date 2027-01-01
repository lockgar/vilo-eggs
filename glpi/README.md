# ViLo · GLPI

[Egg JSON](egg-glpi.json) · [Dockerfile](Dockerfile) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/glpi.yml)

## HU

Külön üres MariaDB szükséges. Az első belépés után cseréld a kezdeti jelszavakat. Mentsd a config, marketplace és files könyvtárakat. PHP tesztkiszolgáló.

Kísérleti linux/amd64. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt korlátozd az elérést. Használj HTTPS proxyt. Az APP_URL végére ne tegyél perjelet. A külső adatbázis legyen külön tesztpéldány, az indítás automatikus migrációt végezhet. Titkokat csak a saját szervereden adj meg. A valódi Wings-teszt még hátravan.

## EN

Provide an empty MariaDB. Change initial credentials and preserve config, marketplace and files. PHP test server.

Experimental linux/amd64. Use Admin → Nests → Import Egg, a port above 1024 and Skip Egg Install Script. Restrict access before first boot and use HTTPS. Omit the trailing slash from APP_URL. Use dedicated test databases, startup may run migrations. Wings validation pending.

## Mentés / Backup

Állítsd le az alkalmazást, mentsd a teljes /home/container könyvtárat, a panelbeállításokat és a külső adatbázist. Azonos verzióval állítsd vissza.

Stop the app, back up /home/container, settings and external DB, then restore with the matching image.

```sh
docker pull ghcr.io/lockgar/vilo-glpi:test-1
```
