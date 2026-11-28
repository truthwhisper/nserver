# syntax=docker.io/docker/dockerfile:1
FROM docker.io/aspanic/nserver:alpine
LABEL maintainer="lucathar@gmail.com"
RUN set -eux \
    apk update \
    && apk add --no-cache curl \
    ca-certificates \
    tzdata \
    build-base \
    musl-dev \
    wget \
    git \
    && rm -rf /var/cache/apk/*
CMD ["/bin/sh"]
