# Template from https://github.com/bitbetterde/paperless-ngx-erechnung
# This Dockerfile extends the official paperless-ngx image to include the erechnung plugin

FROM ghcr.io/paperless-ngx/paperless-ngx:3.6.0

USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
  default-jre-headless fop \
&& rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir paperless-ngx-erechnung
USER paperless
