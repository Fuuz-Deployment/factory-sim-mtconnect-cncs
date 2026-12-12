# The simulator's image. Build context is the repo root:   docker build -t plant-sim-mtconnect-cnc .
# (docker compose up --build does this; the release workflow builds it for amd64 and arm64.)

# build on the runner's own platform: the output is plain JS (prebuilt native addons ship for every arch), and
# running npm under QEMU for arm64 crashes with "Illegal instruction"
FROM --platform=$BUILDPLATFORM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund
COPY . .

# cppagent 2.8.0.6 (Apache-2.0, github.com/mtconnect/cppagent): a musl binary that needs only
# libstdc++ and libgcc, both already in node:22-alpine. Copied with its schemas and styles.
FROM mtconnect/agent:2.8.0.6 AS cppagent

FROM node:22-alpine
# the release this image belongs to (the release workflow passes it); the page header shows it
ARG SIM_VERSION=
ENV SIM_VERSION=${SIM_VERSION}
ENV NODE_ENV=production \
    UI_PORT=8080 \
    STATE_FILE=/data/config.json \
    AGENT_DIR=/data/agent \
    MTCAGENT_BIN=/usr/bin/mtcagent \
    MTCAGENT_DATA=/mtconnect/data
COPY --from=cppagent /usr/bin/mtcagent /usr/bin/mtcagent
COPY --from=cppagent /mtconnect/data /mtconnect/data
WORKDIR /app
COPY --from=build /app ./
RUN mkdir -p /data/agent && chown -R node:node /data && /usr/bin/mtcagent version >/dev/null
USER node
VOLUME /data
# 8080 = config UI + control API; 5000 = agent (FANUC / Mori presets); 8082 = agent (Haas presets).
# The agent port is PROTOCOL_PORT (compose sets it per machine), else the preset's settings.port.
EXPOSE 8080 5000 8082
HEALTHCHECK --interval=15s --timeout=3s --start-period=20s CMD wget -qO- http://127.0.0.1:8080/api/health >/dev/null || exit 1
CMD ["node", "src/main.mjs"]
