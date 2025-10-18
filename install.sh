#!/bin/bash

# Kali Baseline Installation Script
# This script recreates the baseline Kali Linux environment

set -e

echo "🚀 Starting Kali Baseline Installation..."

# Update system first
echo "📦 Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install essential packages
echo "🔧 Installing essential packages..."
sudo apt install -y \
    git \
    curl \
    wget \
    vim \
    nano \
    htop \
    tree \
    unzip \
    zip \
    build-essential \
    software-properties-common \
    apt-transport-https \
    ca-certificates \
    gnupg \
    lsb-release

# Install pipx for Python package management
echo "🐍 Installing pipx..."
sudo apt install -y pipx
pipx ensurepath

# Install Go if not present
if ! command -v go &> /dev/null; then
    echo "🔨 Installing Go..."
    wget https://go.dev/dl/go1.21.5.linux-amd64.tar.gz
    sudo tar -C /usr/local -xzf go1.21.5.linux-amd64.tar.gz
    echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.zshrc
    echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
    export PATH=$PATH:/usr/local/go/bin
    rm go1.21.5.linux-amd64.tar.gz
fi

# Setup Go environment
echo "🔧 Setting up Go environment..."
mkdir -p ~/go/bin
export GOPATH=$HOME/go
export PATH=$PATH:$(go env GOPATH)/bin
echo 'export GOPATH=$HOME/go' >> ~/.zshrc
echo 'export PATH=$PATH:$GOPATH/bin' >> ~/.zshrc
echo 'export GOPATH=$HOME/go' >> ~/.bashrc
echo 'export PATH=$PATH:$GOPATH/bin' >> ~/.bashrc

# Install AI tools
echo "🤖 Installing AI tools..."
go install github.com/sigoden/aichat/cmd/aichat@latest
pipx install shell-gpt

# Install Python packages
echo "🐍 Installing Python packages..."
pip3 install --upgrade pip
pip3 install --upgrade shell-gpt

# Install additional tools from history
echo "🛠️ Installing additional tools..."
sudo apt install -y \
    nmap \
    wireshark \
    aircrack-ng \
    hashcat \
    john \
    hydra \
    metasploit-framework \
    burpsuite \
    sqlmap \
    nikto \
    dirb \
    gobuster \
    enum4linux \
    smbclient \
    rdesktop \
    freerdp2-x11

# Copy configuration files
echo "📋 Copying configuration files..."
if [ -d "configs" ]; then
    cp -r configs/* ~/ 2>/dev/null || true
fi

# Configure display and screen settings
echo "🖥️ Configuring display settings..."
./scripts/configure-display-settings.sh

echo "✅ Kali Baseline installation completed!"
echo "🔄 Please restart your shell or run 'source ~/.zshrc' to apply changes"
