FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    libssh-dev \
    libssl-dev \
    libidn11-dev \
    libpcre3-dev \
    automake \
    autoconf \
    pkg-config \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/vanhauser-thc/thc-hydra.git /hydra && \
    cd /hydra && \
    ./configure && \
    make && \
    make install && \
    rm -rf /hydra

ENTRYPOINT ["/bin/bash", "-c", "tail -f /dev/null"]
