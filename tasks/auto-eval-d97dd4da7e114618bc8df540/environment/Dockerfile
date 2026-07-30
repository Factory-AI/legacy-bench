FROM node:22.19-bookworm

RUN apt-get update   && apt-get install -y --no-install-recommends     bash     ca-certificates     git     openssh-client     python3     make     g++   && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace/factory-mono
COPY setup-autoeval-repo.sh /usr/local/bin/setup-autoeval-repo
RUN chmod +x /usr/local/bin/setup-autoeval-repo
