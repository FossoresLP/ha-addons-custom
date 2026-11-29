ARG BUILD_FROM=ghcr.io/home-assistant/base-python:3.13-alpine3.24
FROM ${BUILD_FROM}

ENV PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Install the upstream wyoming-openai package from PyPI
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

COPY run.sh .
RUN chmod +x run.sh

CMD ["./run.sh"]

LABEL \
    org.opencontainers.image.title="Home Assistant Add-on: Wyoming OpenAI Adapter" \
    org.opencontainers.image.description="OpenAI-Compatible Proxy Middleware for the Wyoming Protocol" \
    org.opencontainers.image.source="https://github.com/FossoresLP/ha-addons-custom" \
    org.opencontainers.image.licenses="Apache-2.0"
