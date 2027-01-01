# ViLo · ntfy

[Egg JSON](egg-ntfy.json) · [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/ntfy.yml) · [Image source](Dockerfile)

## HU

Kísérleti amd64 verzió. Admin → Nests → Import Egg. Külön tesztszerveren válassz 1024 feletti portot és a Skip Egg Install Script opciót. Első indítás előtt védd a felületet, és csak HTTPS mögött tedd elérhetővé. Frissítés előtt leállított állapotban mentsd a teljes /home/container könyvtárat és az esetleges külső adatbázist. Visszaállításkor használd a mentéshez tartozó image-et. A Wings-teszt még hátravan.

Alapból tiltott hozzáférés. A konténerben a megfelelő auth.db fájllal hozz létre felhasználót és adj témánként jogosultságot. Csatolmányok nélkül.

## EN

Experimental amd64. Admin → Nests → Import Egg. Use a test server with a port above 1024 and Skip Egg Install Script. Restrict access before startup and use HTTPS. Stop and back up /home/container and any external database before upgrades. Restore with the matching image. Wings validation pending.

Default deny. Create a user and grant topic access inside the running container. Attachments disabled.

```sh
ntfy user add --auth-file /home/container/auth.db operator
ntfy access --auth-file /home/container/auth.db operator alerts rw
```

```sh
docker pull ghcr.io/lockgar/vilo-ntfy:test-1
```
