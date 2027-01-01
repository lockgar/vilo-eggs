# ViLo Eggs Catalog

## HU

Importáld az egg-eggs-catalog.json fájlt az Admin → Nests → Import Egg menüben. Hozz létre egy szervert 1024 feletti szabad HTTP-porttal. Jelöld be a Skip Egg Install Script opciót. Az indítóparancs és az image maradhat az alapértéken. Nem kell adatbázis, token vagy kézi fájlfeltöltés.

Az eggs.vilo.hu DNS-rekordja a saját HTTPS proxydra mutasson. A proxy célja a Wings node elérhető címe és a kiosztott HTTP-port. Azonos gépen is ellenőrizd a proxy hálózatából, hogy a cél elérhető. A korábbi külső tárhely CNAME és TXT rekordjaira ehhez nincs szükség.

A böngésző betöltéskor és ötpercenként frissít GitHubról. Tartalékként az image tartalmazza a buildkori katalógust. Felületi változáskor indítsd újra a szervert friss image-dzsel. A letöltésekhez GitHub-elérés kell.

## EN

Import the Egg and skip the install script. Allocate an HTTP port above 1023. Point DNS at your HTTPS reverse proxy and forward to the reachable Wings allocation. No database or token required. Metadata refreshes on load and every five minutes. Restart with the latest image for UI changes.

Build from the repository root with python3 catalog/build.py followed by docker build -f eggs-catalog/Dockerfile -t vilo-eggs-catalog .
