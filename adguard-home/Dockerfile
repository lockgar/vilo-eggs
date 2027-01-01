FROM adguard/adguardhome:v1.0.3 AS src
FROM alpine:3.22
USER root
RUN if command -v apk; then apk add --no-cache curl tini apache2-utils bind-tools; else apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tini && rm -rf /var/lib/apt/lists/*; fi
COPY --from=src /opt/adguardhome/AdGuardHome /usr/local/bin/AdGuardHome
RUN cat /usr/local/bin/AdGuardHome > /tmp/agh && mv /tmp/agh /usr/local/bin/AdGuardHome && chmod 755 /usr/local/bin/AdGuardHome
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/home/container/.config XDG_DATA_HOME=/home/container/.local/share
USER 1000:1000
WORKDIR /home/container
HEALTHCHECK NONE
ENTRYPOINT ["tini","-g","--","/opt/vilo/run"]
