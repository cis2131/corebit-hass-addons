# CoreBit Home Assistant add-on image.
#
# This is the NORMAL published CoreBit production image with a self-contained
# PostgreSQL bundled on top, so a Home Assistant user gets a one-click install with
# no external database — exactly like Frigate bundles what it needs. It layers ONLY;
# it never modifies the base image, so the professional product is untouched.
#
# COREBIT_VERSION pins which released CoreBit image this add-on wraps (set by CI /
# build-and-publish.sh). Keeping it explicit means the Hobby track is published on
# demand and never auto-follows the production track.
ARG COREBIT_VERSION=latest
FROM ghcr.io/cis2131/corebit-docker:${COREBIT_VERSION}

# Bundle PostgreSQL (server) alongside the client already present in the base image.
# Alpine ships versioned packages; try the generic name, fall back to a pinned major.
RUN apk add --no-cache postgresql postgresql-contrib su-exec 2>/dev/null \
    || apk add --no-cache postgresql16 postgresql16-contrib su-exec \
    || apk add --no-cache postgresql15 postgresql15-contrib su-exec

# The add-on orchestrator: brings up the bundled Postgres under /data, then hands
# off to CoreBit's normal entrypoint (which runs migrations + starts the app).
COPY run.sh /run.sh
RUN chmod +x /run.sh

ENV PORT=3000
WORKDIR /app
ENTRYPOINT ["/run.sh"]
