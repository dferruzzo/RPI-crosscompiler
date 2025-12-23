FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Dependências básicas
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    pkg-config \
    wget \
    curl \
    ca-certificates \
    sudo \
    vim \
    python3 \
    python3-pip \
    crossbuild-essential-arm64 \
    && rm -rf /var/lib/apt/lists/*

# Variáveis de ambiente do toolchain
ENV CC=aarch64-linux-gnu-gcc
ENV CXX=aarch64-linux-gnu-g++
ENV AR=aarch64-linux-gnu-ar
ENV LD=aarch64-linux-gnu-ld
ENV STRIP=aarch64-linux-gnu-strip

WORKDIR /workspace


