FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    sudo \
    curl \
    wget \
    git \
    unzip \
    zip \
    ca-certificates \
    build-essential \
    openssh-client \
    nano \
    vim \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

COPY project.zip /tmp/project.zip

RUN unzip /tmp/project.zip -d /workspace \
    && rm /tmp/project.zip

CMD ["/bin/bash"]
