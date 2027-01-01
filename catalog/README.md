# ViLo Eggs katalógus

A főág Egg-, README-, metaadat- és digest-változásai után a sync-eggs.yml a catalog-data ág catalog.json fájlját frissíti. A böngésző betöltéskor, majd ötpercenként olvassa a nyilvános ágat. Új alkalmazás az alkalmazásnév/egg-alkalmazásnév.json útvonalon automatikusan megjelenik. Egyedi kategória és leírás az apps.txt fájlba kerül.

Saját statikus tárhelyhez a repó gyökeréből:

```sh
python3 catalog/build.py
cp catalog.json catalog/site/
python3 -m http.server 8080 --bind 127.0.0.1 --directory catalog/site
```

A catalog/site mappát a generált catalog.json fájllal együtt kell közzétenni. A felület változtatása külön telepítést igényel. A GitHub-szinkron csak az adatokat módosítja.
