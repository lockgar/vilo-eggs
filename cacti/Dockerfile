FROM debian:bookworm-slim
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y curl ca-certificates libapache2-mod-php php-cli php-snmp php-xml php-gd php-gmp php-mbstring php-mysql php-ldap php-intl rrdtool snmp mariadb-client && mkdir /opt/cacti && curl -fsSL https://github.com/Cacti/cacti/archive/refs/tags/release/1.2.30.tar.gz -o /tmp/c.tar.gz && tar xzf /tmp/c.tar.gz -C /opt/cacti --strip-components=1 && echo 'memory_limit=512M\nmax_execution_time=120\ndate.timezone=UTC' > /etc/php/8.2/apache2/conf.d/99-local.ini
USER root
RUN echo 'Listen ${SERVER_PORT}' > /etc/apache2/ports.conf && printf 'DocumentRoot /home/container/www\n<Directory /home/container/www>\nOptions FollowSymLinks\nAllowOverride All\nRequire all granted\n</Directory>\n' > /etc/apache2/sites-available/000-default.conf && sed -i 's@/var/lib/php/sessions@/home/container/tmp@g' /etc/php/*/apache2/php.ini 2>/dev/null || test -d /usr/src/nextcloud

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
