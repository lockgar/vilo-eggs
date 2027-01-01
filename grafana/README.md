# ViLo · grafana

[Egg JSON](egg-grafana.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/grafana.yml) · [Image source](Dockerfile)

## Magyar

Kísérleti linux/amd64 változat. Ellenőrizd a CI eredményt és az image letöltését. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd az elérést. Használj HTTPS proxyt, cseréld le az alapjelszavakat.

A GRAFANA_PASSWORD legalább 16 karakter legyen. Az admin első jelszava. A meglévő fiókét a felületen változtasd meg.

## English

Experimental linux/amd64. Verify CI and image access first. Admin → Nests → Import Egg. Create a test server with a port above 1024 and Skip Egg Install Script. Restrict access before first start. Use HTTPS and replace default passwords.

Set GRAFANA_PASSWORD to at least 16 characters for initial admin setup. Change existing credentials in Grafana.

## Data / Adatok

data, plugins

Leállítás után mentsd a teljes /home/container könyvtárat és a külső adatbázist. Visszaállításhoz őrizd meg az image digestjét is.

Stop before backing up all of /home/container and any external database. Keep the image digest for rollback.

```sh
docker pull ghcr.io/lockgar/vilo-grafana:test-1
# Local build from repository root / Helyi build a repó gyökeréből
docker build -t ghcr.io/lockgar/vilo-grafana:test-1 grafana
```
