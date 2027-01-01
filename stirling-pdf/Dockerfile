FROM stirlingtools/stirling-pdf:latest
USER root
RUN command -v curl || apk add --no-cache curl
RUN jar=$(find / -type f -name '*.jar' -size +30M | head -1); test -n "$jar" && ln -s "$jar" /vilo.jar

LABEL org.opencontainers.image.source="https://github.com/lockgar/vilo-eggs"
COPY --chmod=0555 start.sh /opt/vilo/run
ENV HOME=/home/container
WORKDIR /home/container
USER 1000:1000
HEALTHCHECK NONE
ENTRYPOINT ["/opt/vilo/run"]
