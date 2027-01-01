FROM vaultwarden/server:1.38.0
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs" \
      org.opencontainers.image.title="ViLo Vaultwarden for Wings" \
      org.opencontainers.image.version="1.38.0-vilo.1"
WORKDIR /home/container
COPY --chmod=0555 entrypoint.sh /usr/local/bin/vilo-start
ENV HOME=/home/container DATA_FOLDER=/home/container/data WEB_VAULT_FOLDER=/web-vault
USER 1000:1000
HEALTHCHECK --interval=30s --timeout=5s CMD curl -fsS "http://127.0.0.1:$SERVER_PORT/alive" || exit 1
ENTRYPOINT ["/usr/local/bin/vilo-start"]
