FROM docker:29-cli

RUN apk add --no-cache \
      bash \
      curl \
      jq \
      openssl

COPY rootfs/ /

RUN chmod 0755 /usr/local/bin/project-nomad-unraid

LABEL org.opencontainers.image.title="Project NOMAD for Unraid" \
      org.opencontainers.image.description="Community-maintained Unraid launcher for the official Project NOMAD Docker Compose stack" \
      org.opencontainers.image.source="https://github.com/hognut/unraid-project-nomad" \
      org.opencontainers.image.licenses="Apache-2.0"

HEALTHCHECK --interval=30s --timeout=10s --start-period=90s --retries=3 \
  CMD docker inspect --format='{{.State.Running}}' nomad_admin 2>/dev/null | grep -q true

ENTRYPOINT ["/usr/local/bin/project-nomad-unraid"]
