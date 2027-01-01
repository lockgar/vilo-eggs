# ViLo Eggs

Pterodactyl Wings alkalmazássablonok • Application templates for Pterodactyl Wings

| Alkalmazás / Application | Állapot / Status |
| --- | --- |
| [Vaultwarden](vaultwarden/) | Kísérleti / Experimental |

Éles adatok előtt külön tesztpéldányon ellenőrizd a mentést és a visszaállítást.
Test backup and restore on a separate instance before storing real data.

[![Anonymous pull and runtime test](https://github.com/lockgar/vilo-eggs/actions/workflows/check-public.yml/badge.svg)](https://github.com/lockgar/vilo-eggs/actions/workflows/check-public.yml)

[Vaultwarden Egg JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/vaultwarden/egg-vaultwarden.json) · [Első sikeres ellenőrzés / First successful verification](https://github.com/lockgar/vilo-eggs/actions/runs/53156195730)

A teszt bejelentkezés nélkül tölti le az image-et, majd két konténert indít egymás után ugyanazzal az adatkönyvtárral. A Wings alatti teszt még hátravan.

The test pulls the image anonymously and starts two successive containers sharing the same data directory. Wings validation is pending.
