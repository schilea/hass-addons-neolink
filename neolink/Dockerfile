ARG BUILD_FROM
FROM rust:1.83-slim-bookworm AS builder

# Dependințe necesare pentru compilarea neolink (GStreamer + SSL)
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    pkg-config \
    libssl-dev \
    libgstreamer1.0-dev \
    libgstreamer-plugins-base1.0-dev \
    libgstrtspserver-1.0-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Clonăm repository-ul cerut
RUN git clone https://github.com/victorpicaud/neolink.git /src
WORKDIR /src

# Compilăm în modul release
RUN cargo build --release

# Imaginea finală compatibilă Home Assistant (Debian-based sau Alpine cu glibc compat)
# Notă: folosim debian:bookworm-slim ca bază runtime pentru compatibilitate directă cu binarul GStreamer compilat
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    jq \
    bash \
    ca-certificates \
    libssl3 \
    gstreamer1.0-plugins-base \
    gstreamer1.0-plugins-good \
    gstreamer1.0-plugins-bad \
    gstreamer1.0-plugins-ugly \
    gstreamer1.0-libav \
    libgstrtspserver-1.0-0 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /src/target/release/neolink /usr/local/bin/neolink
COPY run.sh /
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
