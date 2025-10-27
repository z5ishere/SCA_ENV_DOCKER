# 使用官方 Ubuntu 作为基础镜像
FROM ubuntu:24.04

# 设置环境变量
ENV DEBIAN_FRONTEND=noninteractive

# 安装必要的依赖
RUN apt-get update && apt-get install -y \
    curl \
    python3-pip \
    python3-venv \
    npm \
    cloc \
    && apt-get clean

# 安装 foundry
RUN curl -L https://foundry.paradigm.xyz | bash && \
    . $HOME/.bashrc && \
    foundryup && \
    foundryup -i nightly

# 安装 slither
RUN python3 -m venv /opt/myenv && \
    /opt/myenv/bin/python3 -m pip install slither-analyzer

# 安装 solidity-code-metrics
RUN npm install -g solidity-code-metrics

# 安装 aderyn
RUN curl --proto '=https' --tlsv1.3 https://sh.rustup.rs -sSf | sh -s -- -y && \
    curl --proto '=https' --tlsv1.2 -LsSf https://github.com/cyfrin/aderyn/releases/latest/download/aderyn-installer.sh | bash


# Set git
RUN git config --global user.email "test@test.com" &&   git config --global user.name "test"


# 设置工作目录
WORKDIR /workspace

# 设置默认shell为bash
ENTRYPOINT ["/bin/bash"]
