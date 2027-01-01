# ViLo Eggs

Pterodactyl Wings alkalmazássablonok • Application templates for Pterodactyl Wings

| Alkalmazás / Application | Állapot / Status |
| --- | --- |
| [uptime-kuma](uptime-kuma/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/uptime-kuma.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/uptime-kuma/egg-uptime-kuma.json) |
| [grafana](grafana/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/grafana.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/grafana/egg-grafana.json) |
| [gitea](gitea/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/gitea.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/gitea/egg-gitea.json) |
| [osrm](osrm/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/osrm.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/osrm/egg-osrm.json) |
| [nominatim](nominatim/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/nominatim.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/nominatim/egg-nominatim.json) |
| [cacti](cacti/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/cacti.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/cacti/egg-cacti.json) |
| [zabbix](zabbix/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/zabbix.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/zabbix/egg-zabbix.json) |
| [nextcloud](nextcloud/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/nextcloud.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/nextcloud/egg-nextcloud.json) |
| [nginx-proxy-manager](nginx-proxy-manager/) | [CI](https://github.com/lockgar/vilo-eggs/actions/workflows/nginx-proxy-manager.yml) · [JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/nginx-proxy-manager/egg-nginx-proxy-manager.json) |
| [Vaultwarden](vaultwarden/) | Kísérleti / Experimental |

Éles adatok előtt külön tesztpéldányon ellenőrizd a mentést és a visszaállítást.
Test backup and restore on a separate instance before storing real data.

[![Anonymous pull and runtime test](https://github.com/lockgar/vilo-eggs/actions/workflows/check-public.yml/badge.svg)](https://github.com/lockgar/vilo-eggs/actions/workflows/check-public.yml)

[Vaultwarden Egg JSON](https://raw.githubusercontent.com/lockgar/vilo-eggs/main/vaultwarden/egg-vaultwarden.json) · [Első sikeres ellenőrzés / First successful verification](https://github.com/lockgar/vilo-eggs/actions/runs/53156195730)

A teszt bejelentkezés nélkül tölti le az image-et, majd két konténert indít egymás után ugyanazzal az adatkönyvtárral. A Wings alatti teszt még hátravan.

The test pulls the image anonymously and starts two successive containers sharing the same data directory. Wings validation is pending.

