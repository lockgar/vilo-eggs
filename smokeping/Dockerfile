FROM debian:bookworm-slim
USER root
RUN if command -v apk; then apk add --no-cache curl tini; else apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tini && rm -rf /var/lib/apt/lists/*; fi
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends smokeping lighttpd && mkdir -p /srv/www && cp -L /usr/lib/cgi-bin/smokeping.cgi /srv/www/smokeping.cgi && sed -i 's|/etc/smokeping/config|/home/container/tmp/config|g' /srv/www/smokeping.cgi
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/home/container/.config XDG_DATA_HOME=/home/container/.local/share
USER 1000:1000
WORKDIR /home/container
HEALTHCHECK NONE
ENTRYPOINT ["tini","-g","--","/opt/vilo/run"]
