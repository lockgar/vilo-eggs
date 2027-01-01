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
USER root
RUN rm -rf /var/lib/logrotate && ln -s /home/container/data/logrotate /var/lib/logrotate && rm -rf /var/log/nginx && ln -s /home/container/data/logs /var/log/nginx && for f in ip_ranges resolvers; do ln -sf /home/container/data/$f.conf /etc/nginx/conf.d/include/$f.conf; done && nginx -V
USER 1000:1000
USER root
RUN rm -rf /var/lib/nginx && ln -s /tmp/nginx /var/lib/nginx && sed -i -E '/^[[:space:]]*su[[:space:]]/d; s/ npm npm$//' /etc/logrotate.d/nginx-proxy-manager
USER 1000:1000
