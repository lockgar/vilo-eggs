FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive PATH=/usr/lib/postgresql/16/bin:/venv/bin:$PATH
RUN apt-get update && apt-get install -y curl postgresql-16-postgis-3 osm2pgsql python3-venv python3-icu python3-psycopg libnss-wrapper && python3 -m venv --system-site-packages /venv && /venv/bin/pip install nominatim-db==5.3.0 nominatim-api==5.3.0 falcon uvicorn asyncpg psycopg[binary]

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
