ARG BUILD_FROM=ghcr.io/home-assistant/base:3.24
FROM ${BUILD_FROM}

# Set shell
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Install .NET 10 ASP.NET Core runtime and dependencies
# (libmsquic is needed for DNS-over-QUIC and HTTP/3)
RUN apk add --no-cache \
    aspnetcore10-runtime \
    ca-certificates \
    curl \
    icu-libs \
    jq \
    libmsquic \
    nginx

WORKDIR /opt/technitium

# Download and extract Technitium DNS Server. The web UI is served below a
# sub-path through ingress, so make its few absolute paths relative.
ARG TECHNITIUM_VERSION=15.6.2
RUN curl -fsSL -o DnsServerPortable.tar.gz \
        "https://download.technitium.com/dns/archive/${TECHNITIUM_VERSION}/DnsServerPortable.tar.gz" \
    && tar -xzf DnsServerPortable.tar.gz \
    && rm DnsServerPortable.tar.gz \
    && sed -i "s#src='/img/#src='img/#g" www/js/*.js \
    && sed -i 's#window.location = "/";#window.location = "./";#' www/js/common.js \
    && if grep -qE "src='/img/|window\.location = \"/\";" www/js/*.js; then \
        echo "Patching absolute web UI paths failed" && exit 1; \
    fi

COPY rootfs /

LABEL \
    org.opencontainers.image.title="Home Assistant Add-on: Technitium DNS Server" \
    org.opencontainers.image.description="An open source authoritative as well as recursive DNS server" \
    org.opencontainers.image.source="https://github.com/FossoresLP/ha-addons-custom" \
    org.opencontainers.image.licenses="GPL-3.0"
