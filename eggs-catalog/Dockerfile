FROM caddy:2-alpine
RUN apk add --no-cache curl
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY catalog/site/ /srv/catalog/
COPY catalog.json /srv/catalog/catalog.json
COPY eggs-catalog/Caddyfile /etc/caddy/Caddyfile
COPY --chmod=0555 eggs-catalog/start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/tmp/config XDG_DATA_HOME=/tmp/data
WORKDIR /home/container
USER 1000:1000
ENTRYPOINT ["/opt/vilo/run"]
