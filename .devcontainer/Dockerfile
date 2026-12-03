FROM mcr.microsoft.com/devcontainers/base:ubuntu

RUN sudo apt-get update \
    && sudo apt-get install -y --no-install-recommends \
        verilator \
        make \
        g++ \
        git \
    && sudo rm -rf /var/lib/apt/lists/*
