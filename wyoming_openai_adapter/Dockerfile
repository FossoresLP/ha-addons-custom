ARG BUILD_FROM
FROM $BUILD_FROM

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
