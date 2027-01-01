FROM debian:bookworm-slim
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends curl zabbix-server-mysql zabbix-frontend-php php-mysql php-bcmath php-mbstring php-gd php-xml libapache2-mod-php mariadb-client && cp /usr/share/zabbix/conf/zabbix.conf.php.example /tmp/example || test -d /usr/share/zabbix
RUN rm -f /usr/share/zabbix/conf/zabbix.conf.php && ln -s /home/container/zabbix.php /usr/share/zabbix/conf/zabbix.conf.php && printf 'post_max_size=32M\nmax_execution_time=300\nmax_input_time=300\ndate.timezone=UTC\n' > /etc/php/8.2/apache2/conf.d/99-local.ini
USER root
RUN echo 'Listen ${SERVER_PORT}' > /etc/apache2/ports.conf && printf 'DocumentRoot /usr/share/zabbix\n<Directory /usr/share/zabbix>\nOptions FollowSymLinks\nAllowOverride All\nRequire all granted\n</Directory>\n' > /etc/apache2/sites-available/000-default.conf && sed -i 's@/var/lib/php/sessions@/home/container/tmp@g' /etc/php/*/apache2/php.ini 2>/dev/null

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
