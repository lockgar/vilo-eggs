FROM jc21/nginx-proxy-manager:2 AS upstream
FROM scratch
COPY --from=upstream / /
ENV NODE_ENV=production SUPPRESS_NO_CONFIG_WARNING=1 DISABLE_IPV6=true DB_SQLITE_FILE=/data/database.sqlite NPMHOME=/home/container
RUN rm -rf /data /etc/letsencrypt /var/cache/nginx /run/nginx && ln -s /home/container/data /data && ln -s /home/container/certs /etc/letsencrypt && ln -s /tmp/nginx /var/cache/nginx && ln -s /tmp/nginx /run/nginx && rm -f /etc/nginx/conf.d/*.conf && sed -i '/^user /d' /etc/nginx/nginx.conf && command -v node && command -v curl && command -v nginx

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
