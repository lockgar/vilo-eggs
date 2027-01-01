FROM nextcloud:apache
USER root
RUN echo 'Listen ${SERVER_PORT}' > /etc/apache2/ports.conf && printf 'DocumentRoot /home/container/www\n<Directory /home/container/www>\nOptions FollowSymLinks\nAllowOverride All\nRequire all granted\n</Directory>\n' > /etc/apache2/sites-available/000-default.conf && sed -i 's@/var/lib/php/sessions@/home/container/tmp@g' /etc/php/*/apache2/php.ini 2>/dev/null || test -d /usr/src/nextcloud

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
