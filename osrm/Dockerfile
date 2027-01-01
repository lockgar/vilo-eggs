FROM ghcr.io/project-osrm/osrm-backend:latest
USER root
RUN apt-get update && apt-get install -y curl ca-certificates

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
