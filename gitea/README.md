# ViLo · gitea

[Egg JSON](egg-gitea.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/gitea.yml) · [Image source](Dockerfile)

## Magyar

Kísérleti linux/amd64 változat. Ellenőrizd a CI eredményt és az image letöltését. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd az elérést. Használj HTTPS proxyt, cseréld le az alapjelszavakat.

A telepítőben állítsd be a külső HTTPS címet, SQLite-ot és a /home/container/repositories útvonalat. Csak HTTP Git, SSH nélkül.

## English

Experimental linux/amd64. Verify CI and image access first. Admin → Nests → Import Egg. Create a test server with a port above 1024 and Skip Egg Install Script. Restrict access before first start. Use HTTPS and replace default passwords.

Choose the public HTTPS URL, SQLite and /home/container/repositories in setup. HTTP Git only, no SSH.

## Data / Adatok

custom, data, repositories

Leállítás után mentsd a teljes /home/container könyvtárat és a külső adatbázist. Visszaállításhoz őrizd meg az image digestjét is.

Stop before backing up all of /home/container and any external database. Keep the image digest for rollback.

```sh
docker pull ghcr.io/lockgar/vilo-gitea:test-1
# Local build from repository root / Helyi build a repó gyökeréből
docker build -t ghcr.io/lockgar/vilo-gitea:test-1 gitea
```
