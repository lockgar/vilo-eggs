FROM node:24-bookworm AS src
WORKDIR /src
RUN git clone --depth 1 https://github.com/AykutSarac/jsoncrack.com.git . && npm install -g pnpm@10.20.0 && pnpm install --frozen-lockfile
ENV NEXT_TELEMETRY_DISABLED=1 NODE_OPTIONS=--max-old-space-size=5120
RUN pnpm exec turbo run build --filter=www
FROM caddy:2-alpine
RUN apk add --no-cache ca-certificates curl
COPY --from=src /src/apps/www/out /web

RUN test -s /web/index.html
LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
