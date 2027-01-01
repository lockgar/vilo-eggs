FROM lscr.io/linuxserver/speedtest-tracker:latest
USER root
RUN apk add --no-cache tini
RUN command -v curl || apk add --no-cache curl
RUN cd /app/www && find . -type l -lname '/config/*' -delete && mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/framework/purifier storage/logs storage/uploads/images storage/uploads/files storage/backups public/uploads themes bootstrap/cache && touch .env

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
