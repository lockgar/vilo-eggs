FROM corentinth/it-tools:latest AS src
FROM caddy:2-alpine
RUN apk add --no-cache ca-certificates curl
COPY --from=src /usr/share/nginx/html /web

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
