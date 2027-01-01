# ViLo · beszel

[Egg JSON](egg-beszel.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/beszel.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

Csak a Hub. Az első admint privát hálózaton hozd létre. Az ügynök külön telepítendő. Mentsd a beszel_data könyvtárat.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Hub only. Create the first admin privately. Install agents separately. Back up beszel_data.

```sh
docker pull ghcr.io/lockgar/vilo-beszel:test-1
```
