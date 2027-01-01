FROM dpage/pgadmin4:latest
USER root
RUN if command -v apk; then apk add --no-cache curl tini; else apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tini && rm -rf /var/lib/apt/lists/*; fi
RUN sed -i "s|/var/lib/pgadmin|/home/container/data|g;s|/var/log/pgadmin|/home/container/data|g" /pgadmin4/config*.py
RUN printf "DATA_DIR = '/home/container/data'\nLOG_FILE = '/home/container/data/pgadmin4.log'\nSQLITE_PATH = '/home/container/data/pgadmin4.db'\nSESSION_DB_PATH = '/home/container/data/sessions'\nSTORAGE_DIR = '/home/container/data/storage'\n" > /pgadmin4/config_local.py
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/home/container/.config XDG_DATA_HOME=/home/container/.local/share
USER 1000:1000
WORKDIR /home/container
HEALTHCHECK NONE
ENTRYPOINT ["tini","-g","--","/opt/vilo/run"]
