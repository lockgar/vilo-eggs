FROM filebrowser/filebrowser:latest AS src
FROM alpine:3.22
RUN apk add --no-cache ca-certificates curl
COPY --from=src /filebrowser /usr/bin/filebrowser

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
