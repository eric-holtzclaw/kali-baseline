#!/bin/bash

# Custom Tools Installation Script
# Installs tools found in bash history analysis

set -e

echo "🛠️ Installing custom tools..."

# Install aichat (Go-based AI chat tool)
echo "Installing aichat..."
if command -v go &> /dev/null; then
    go install github.com/sigoden/aichat/cmd/aichat@latest
    echo "✅ aichat installed"
else
    echo "❌ Go not found, skipping aichat"
fi

# Install shell-gpt via pipx
echo "Installing shell-gpt..."
if command -v pipx &> /dev/null; then
    pipx install shell-gpt
    echo "✅ shell-gpt installed"
else
    echo "❌ pipx not found, installing shell-gpt via pip3..."
    pip3 install --upgrade shell-gpt
fi

# Install additional Python tools
echo "Installing Python tools..."
pip3 install --upgrade pip
pip3 install --upgrade shell-gpt

# Setup Go environment if needed
if [ ! -d "$HOME/go" ]; then
    mkdir -p "$HOME/go/bin"
    echo "Created Go workspace at $HOME/go"
fi

# Add Go to PATH if not already there
if ! echo "$PATH" | grep -q "$HOME/go/bin"; then
    echo 'export PATH="$PATH:$HOME/go/bin"' >> ~/.zshrc
    echo 'export PATH="$PATH:$HOME/go/bin"' >> ~/.bashrc
    echo "Added Go bin to PATH"
fi

echo "✅ Custom tools installation completed!"
