FROM rustdesk/rustdesk-server:latest AS src
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y netcat-openbsd
COPY --from=src /usr/bin/hbbs /usr/bin/hbbr /usr/bin/

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
