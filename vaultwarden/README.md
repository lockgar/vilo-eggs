# Vaultwarden · Wings · linux/amd64

**Kísérleti / Experimental** · [Egg JSON](egg-vaultwarden.json) · [Actions](https://github.com/lockgar/vilo-eggs/actions) · [Upstream 1.38.0 / AGPL-3.0](https://github.com/dani-garcia/vaultwarden/tree/1.38.0)

## Magyar

1. Ellenőrizd a sikeres Actions futást és a GHCR hozzáférést a Wings gépről az alábbi paranccsal. A privát csomaghoz állíts be olvasási jogosultságot a Wings registry beállításaiban. A csomag láthatósága külön szabályozható.
2. Admin → Nests → Import Egg. Hozz létre egy tesztszervert 1024 feletti porttal. Jelöld be a Skip Egg Install Script opciót, az indítás magától létrehozza az adatkönyvtárat. A startup parancs rögzített.
3. DOMAIN legyen például https://vault.example.org záró perjel nélkül. A HTTPS proxy továbbítsa a Host, X-Forwarded-Proto és WebSocket fejléceket, írja felül az X-Real-IP értékét. Az alkalmazás HTTP portját csak a proxy érhesse el. Kizárólag megbízható adminok férjenek hozzá a panelhez, fájlokhoz és mentésekhez.
4. Az első fiókhoz korlátozd a proxyt a saját IP-dre, majd SIGNUPS_ALLOWED=true mellett indítsd újra a szervert. Regisztráció után állítsd vissza false-ra, indítsd újra, és ellenőrizd a regisztráció tiltását a korlátozás feloldása előtt.
5. Alapból SQLite. Külső MySQL/MariaDB esetén már az első indítás előtt adj meg DATABASE_URL értéket, URL-kódolt jelszóval, titkosított vagy elkülönített kapcsolaton. Az adatbázisváltás külön migráció. SMTP-hez állíts be szervert, feladót és hitelesítést. Az adminfelülethez csak Argon2id hash használható. A data/config.json felülírhatja a panel értékeit. A rejtett változókat a szerver üzemeltetője elérheti.
6. Frissítés előtt állítsd le a szervert, mentsd titkosítva a teljes data könyvtárat, a panelbeállításokat és a külső adatbázist is. Jegyezd fel az image digestjét. Visszaállításkor az eredeti image és az azonos időpontból származó mentések együtt kellenek. Elkülönített Wings példányon ellenőrizd a belépést, tesztbejegyzést, csatolmányt, újraindítást, leállást, memóriaigényt és visszaállítást.

## English

1. Confirm a successful workflow and pull the image from the Wings node. Configure read access in Wings for a private package. Import the JSON under Admin → Nests. Select Skip Egg Install Script and allocate a port above 1024. The fixed entrypoint creates data on first boot.
2. Set DOMAIN to an HTTPS origin without a trailing slash. Restrict HTTP access to the proxy. Forward Host, X-Forwarded-Proto and WebSocket upgrades and overwrite X-Real-IP. Restrict access to your IP while enabling SIGNUPS_ALLOWED temporarily. Restart, create the first user, disable signups, restart and verify before opening access.
3. SQLite is the default. For external MySQL/MariaDB set DATABASE_URL before first boot using a URL-encoded password and an isolated or encrypted connection. Changing engines requires migration. Configure SMTP host, sender and credentials together. Optional ADMIN_TOKEN accepts an Argon2id hash. Trust only authorized operators with panel, files and backups. Hidden variables remain accessible to operators. Check data/config.json for overrides.
4. Before upgrading, stop the server, record the digest and encrypt backups of data, settings and any external DB. Restore the matching image and snapshot together. Test login, a dummy item, attachment, restart, graceful shutdown, resource usage and restore on isolated Wings before production.

## Commands / Parancsok

```sh
docker pull ghcr.io/lockgar/vilo-vaultwarden:1.38.0-vilo.1
docker run --rm -it --entrypoint /vaultwarden vaultwarden/server:1.38.0 hash
# Local build from repository root
docker build -t vilo-test vaultwarden
bash vaultwarden/smoke.sh vilo-test
```

[Proxy](https://github.com/dani-garcia/vaultwarden/wiki/Proxy-examples) · [Backup](https://github.com/dani-garcia/vaultwarden/wiki/Backing-up-your-vault) · [Configuration](https://github.com/dani-garcia/vaultwarden/blob/1.38.0/.env.template)
