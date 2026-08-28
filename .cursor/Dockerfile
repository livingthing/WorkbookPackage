# Swift 6.0.3 toolchain on Ubuntu 24.04 for WorkbookPackage.
# Matches CI (swift-actions/setup-swift @ 6.0) and the paths documented in AGENTS.md.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Runtime/build dependencies required by the Swift toolchain on Ubuntu 24.04.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        binutils \
        ca-certificates \
        curl \
        git \
        gnupg2 \
        libc6-dev \
        libcurl4-openssl-dev \
        libedit2 \
        libgcc-13-dev \
        libncurses-dev \
        libpython3-dev \
        libstdc++-13-dev \
        libxml2-dev \
        libz3-dev \
        pkg-config \
        tzdata \
        unzip \
        zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# Install the official Swift 6.0.3 release toolchain to /usr/share/swift.
ARG SWIFT_VERSION=6.0.3
RUN set -eux; \
    url="https://download.swift.org/swift-${SWIFT_VERSION}-release/ubuntu2404/swift-${SWIFT_VERSION}-RELEASE/swift-${SWIFT_VERSION}-RELEASE-ubuntu24.04.tar.gz"; \
    mkdir -p /usr/share/swift; \
    curl -fSL "$url" -o /tmp/swift.tar.gz; \
    tar -xzf /tmp/swift.tar.gz -C /usr/share/swift --strip-components=1; \
    rm -f /tmp/swift.tar.gz; \
    /usr/share/swift/usr/bin/swift --version

# Put swift on PATH for login, interactive, and non-interactive shells.
ENV PATH="/usr/share/swift/usr/bin:${PATH}"
RUN printf 'export PATH=/usr/share/swift/usr/bin:$PATH\n' > /etc/profile.d/swift.sh \
    && chmod +x /etc/profile.d/swift.sh

USER ubuntu
