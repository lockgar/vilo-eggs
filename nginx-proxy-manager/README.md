# ViLo · nginx-proxy-manager

[Egg JSON](egg-nginx-proxy-manager.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/nginx-proxy-manager.yml) · [Image source](Dockerfile)

## Magyar

Kísérleti linux/amd64 változat. Ellenőrizd a CI eredményt és az image letöltését. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd az elérést. Használj HTTPS proxyt, cseréld le az alapjelszavakat.

Kísérleti adminfelület. A 3000-es belső API-portot ne tedd közzé. A proxyhoz külön 80/443 kiosztás és megfelelő node-beállítás kell. ACME és proxyforgalom nincs igazolva.

## English

Experimental linux/amd64. Verify CI and image access first. Admin → Nests → Import Egg. Create a test server with a port above 1024 and Skip Egg Install Script. Restrict access before first start. Use HTTPS and replace default passwords.

Experimental admin interface. Keep internal API port 3000 private. Proxy traffic requires separate 80/443 allocations and suitable node configuration. ACME and proxy traffic unverified.

## Data / Adatok

data, certs

Leállítás után mentsd a teljes /home/container könyvtárat és a külső adatbázist. Visszaállításhoz őrizd meg az image digestjét is.

Stop before backing up all of /home/container and any external database. Keep the image digest for rollback.

```sh
docker pull ghcr.io/lockgar/vilo-nginx-proxy-manager:test-1
# Local build from repository root / Helyi build a repó gyökeréből
docker build -t ghcr.io/lockgar/vilo-nginx-proxy-manager:test-1 nginx-proxy-manager
```
