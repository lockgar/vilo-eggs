# ViLo · zabbix

[Egg JSON](egg-zabbix.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/zabbix.yml) · [Image source](Dockerfile)

## Magyar

Kísérleti linux/amd64 változat. Ellenőrizd a CI eredményt és az image letöltését. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Az első indítás előtt korlátozd az elérést. Használj HTTPS proxyt, cseréld le az alapjelszavakat.

Külön MySQL 8.0 (utf8mb4_bin) adatbázisba sorrendben importáld a schema, images és data SQL fájlokat a /usr/share/zabbix-server-mysql mappából. Add meg a DB mezőket. Az aktív ügynökökhöz külön 10051/TCP kiosztás kell.

## English

Experimental linux/amd64. Verify CI and image access first. Admin → Nests → Import Egg. Create a test server with a port above 1024 and Skip Egg Install Script. Restrict access before first start. Use HTTPS and replace default passwords.

Import schema, images and data SQL in order from /usr/share/zabbix-server-mysql into a dedicated MySQL 8.0 (utf8mb4_bin). Configure DB fields. Allocate TCP 10051 separately for active agents.

## Data / Adatok

MySQL 8.0 (utf8mb4_bin)

Leállítás után mentsd a teljes /home/container könyvtárat és a külső adatbázist. Visszaállításhoz őrizd meg az image digestjét is.

Stop before backing up all of /home/container and any external database. Keep the image digest for rollback.

```sh
docker pull ghcr.io/lockgar/vilo-zabbix:test-1
# Local build from repository root / Helyi build a repó gyökeréből
docker build -t ghcr.io/lockgar/vilo-zabbix:test-1 zabbix
```
