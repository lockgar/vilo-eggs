FROM invoiceninja/invoiceninja-debian:latest
USER root
RUN if command -v apk; then apk add --no-cache curl tini; else apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tini && rm -rf /var/lib/apt/lists/*; fi
RUN mkdir -p /opt/vilo/www && cp -a /var/www/html/. /opt/vilo/www/ && test -f /opt/vilo/www/artisan && if [ -e /tmp/public/index.php ]; then cp -a /tmp/public /opt/vilo/www/; fi
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/home/container/.config XDG_DATA_HOME=/home/container/.local/share
USER 1000:1000
WORKDIR /home/container
HEALTHCHECK NONE
ENTRYPOINT ["tini","-g","--","/opt/vilo/run"]
