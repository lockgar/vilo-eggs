FROM getmeili/meilisearch:latest
USER root
RUN apk add --no-cache curl

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
STOPSIGNAL SIGINT
ENTRYPOINT ["/opt/vilo/run"]
