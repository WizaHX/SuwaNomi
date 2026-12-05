# Upstream runtime includes Java, CEF libraries, Xvfb, tini and the standard startup scripts.
FROM ghcr.io/suwayomi/suwayomi-server:stable@sha256:7e25953e143c890417d1e69426281c6e8e470cca208b1cbdca684e8236c2bb13 AS runtime

COPY --chown=1000:1000 .docker-build/server.jar /home/suwayomi/startup/tachidesk_latest.jar

# Copy the merged filesystem so the replaced upstream JAR is not retained in a lower layer.
FROM scratch
COPY --from=runtime / /

# Image configuration is not copied with files; match the pinned runtime on both architectures.
ENV JAVA_HOME=/opt/java/openjdk \
    PATH=/opt/java/openjdk/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8 \
    JAVA_VERSION=jdk-25.0.5.1+2 \
    HOME=/home/suwayomi \
    MALLOC_ARENA_MAX=2 \
    JDK_JAVA_OPTIONS="-XX:TrimNativeHeapInterval=60000 -XX:G1PeriodicGCInterval=300000 -XX:MaxHeapFreeRatio=30 -XX:MinHeapFreeRatio=10"
USER suwayomi
WORKDIR /home/suwayomi
EXPOSE 4567
ENTRYPOINT ["tini", "--"]

ARG SOURCE_URL=https://github.com/WizaHX/SuwaNomi
LABEL org.opencontainers.image.title="SuwaNomi" \
      org.opencontainers.image.description="SuwaNomi server and WebUI" \
      org.opencontainers.image.source=$SOURCE_URL \
      org.opencontainers.image.licenses="MPL-2.0"

COPY --chown=1000:1000 .docker-build/webui/ /opt/suwanomi/webui/
COPY --chmod=755 docker/start.sh /opt/suwanomi/start.sh

CMD ["/opt/suwanomi/start.sh"]
