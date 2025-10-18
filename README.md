# Kali Baseline Configuration

This repository contains the baseline configuration for a Kali Linux system, including all installed packages, custom configurations, and setup scripts to recreate the environment.

## System Information

- **OS**: Kali GNU/Linux Rolling 2025.3
- **Kernel**: 6.16.8+kali-amd64
- **Architecture**: x86_64
- **Total Packages**: ~2943 installed packages

## Quick Setup

To recreate this environment on a fresh Kali installation:

```bash
# Clone this repository
git clone <repository-url>
cd kali-baseline

# Run the main installation script
sudo ./install.sh

# Or run individual components
./scripts/install-packages.sh
./scripts/install-tools.sh
./scripts/setup-configs.sh
```

## Contents

- `packages/` - Package lists and installation scripts
- `configs/` - Configuration files and dotfiles
- `scripts/` - Automated installation and setup scripts
- `tools/` - Custom tools and utilities
- `docs/` - Documentation and notes

## Features

- Automated package installation
- Custom tool installations (Go, Python packages, etc.)
- Configuration file management
- Environment setup scripts
- Backup and restore capabilities
