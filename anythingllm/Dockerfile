FROM mintplexlabs/anythingllm:latest
USER root
RUN chmod a+rx /app && rm -rf /app/server/storage && ln -s /home/container/storage /app/server/storage
RUN if command -v apk; then apk add --no-cache curl tini; else apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tini && rm -rf /var/lib/apt/lists/*; fi
RUN rm -f /app/server/.env && ln -s /home/container/storage/.env /app/server/.env
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/home/container/.config XDG_DATA_HOME=/home/container/.local/share
USER 1000:1000
WORKDIR /home/container
HEALTHCHECK NONE
ENTRYPOINT ["tini","-g","--","/opt/vilo/run"]
