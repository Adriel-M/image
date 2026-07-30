# syntax=docker/dockerfile:1

FROM alpine:3.24

# No npm: pnpm is the package manager, which also keeps npm's bundled
# dependencies (and their CVEs) out of the image entirely.
# rust pulls in gcc and musl-dev, which cargo needs to link binaries.
RUN apk add --no-cache \
    bash \
    ca-certificates \
    cargo \
    curl \
    git \
    github-cli \
    jq \
    nodejs \
    pnpm \
    python3 \
    ripgrep \
    rust \
    rust-clippy \
    rustfmt \
    uv

ENV PNPM_HOME=/usr/local/share/pnpm
ENV PATH=$PNPM_HOME/bin:$PATH
# opencode-ai fetches its platform binary in a postinstall script, which pnpm
# does not run unless the package is explicitly allowed to build.
RUN pnpm add -g --allow-build=opencode-ai opencode-ai ntn \
    && pnpm store prune
