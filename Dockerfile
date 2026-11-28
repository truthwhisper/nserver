FROM aspanic/nserver:alpine

LABEL maintainer="lucathar@gmail.com"

RUN apk update \
    && apk add --no-cache curl \
    ca-certificates \
    tzdata \
    build-base \
    musl-dev \
    wget \
    git \
    && rm -rf /var/cache/apk/*

CMD ["/bin/sh"]
