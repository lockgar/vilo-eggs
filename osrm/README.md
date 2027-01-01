# ViLo · osrm

[Egg JSON](egg-osrm.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/osrm.yml) · [Image source](Dockerfile)

## Magyar

Kísérleti linux/amd64 változat. Ellenőrizd a CI eredményt és az image letöltését. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd az elérést. Használj HTTPS proxyt, cseréld le az alapjelszavakat.

Autós MLD profil, két szál. Első indításkor Magyarország. Más régióhoz új kötet és saját HTTPS PBF_URL kell.

## English

Experimental linux/amd64. Verify CI and image access first. Admin → Nests → Import Egg. Create a test server with a port above 1024 and Skip Egg Install Script. Restrict access before first start. Use HTTPS and replace default passwords.

Car MLD, two threads. Hungary by default on first boot. Use a fresh volume and HTTPS PBF_URL to change regions.

## Data / Adatok

region, map.*

Leállítás után mentsd a teljes /home/container könyvtárat és a külső adatbázist. Visszaállításhoz őrizd meg az image digestjét is.

Stop before backing up all of /home/container and any external database. Keep the image digest for rollback.

```sh
docker pull ghcr.io/lockgar/vilo-osrm:test-1
# Local build from repository root / Helyi build a repó gyökeréből
docker build -t ghcr.io/lockgar/vilo-osrm:test-1 osrm
```
