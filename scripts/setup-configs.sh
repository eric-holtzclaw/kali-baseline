#!/bin/bash

# Configuration Setup Script
# Sets up shell configurations and environment

set -e

echo "⚙️ Setting up configurations..."

# Backup existing configs
echo "Creating backups of existing configs..."
mkdir -p ~/.config-backup
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.config-backup/.zshrc.backup
[ -f ~/.bashrc ] && cp ~/.bashrc ~/.config-backup/.bashrc.backup
[ -f ~/.profile ] && cp ~/.profile ~/.config-backup/.profile.backup

# Copy configuration files if they exist
if [ -d "configs" ]; then
    echo "Copying configuration files..."
    cp -r configs/* ~/ 2>/dev/null || true
fi

# Set up Go environment
echo "Setting up Go environment..."
if command -v go &> /dev/null; then
    # Add Go to PATH
    if ! grep -q "GOPATH" ~/.zshrc; then
        echo 'export GOPATH=$HOME/go' >> ~/.zshrc
        echo 'export PATH=$PATH:$GOPATH/bin' >> ~/.zshrc
    fi
    
    if ! grep -q "GOPATH" ~/.bashrc; then
        echo 'export GOPATH=$HOME/go' >> ~/.bashrc
        echo 'export PATH=$PATH:$GOPATH/bin' >> ~/.bashrc
    fi
fi

# Set up pipx path
echo "Setting up pipx path..."
if command -v pipx &> /dev/null; then
    pipx ensurepath
fi

echo "✅ Configuration setup completed!"
echo "🔄 Please restart your shell or run 'source ~/.zshrc' to apply changes"
