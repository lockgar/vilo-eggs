FROM calcom/cal.com:latest
USER root
RUN if command -v apk; then apk add --no-cache curl tini; else apt-get update && apt-get install -y --no-install-recommends curl ca-certificates tini && rm -rf /var/lib/apt/lists/*; fi

RUN test -f /calcom/node_modules/next/dist/bin/next
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container XDG_CONFIG_HOME=/home/container/.config XDG_DATA_HOME=/home/container/.local/share
USER 1000:1000
WORKDIR /home/container
HEALTHCHECK NONE
ENTRYPOINT ["tini","-g","--","/opt/vilo/run"]
USER root
RUN cd /calcom/apps/web && mv next.config.ts next.config.ts.orig && echo "module.exports = require('./.next/required-server-files.json').config" > next.config.js && rm -rf .next/cache && ln -s /home/container/next-cache .next/cache
USER 1000:1000
