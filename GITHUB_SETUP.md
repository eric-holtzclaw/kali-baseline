# GitHub Setup Guide

## Creating the Repository on GitHub

1. **Go to GitHub.com** and sign in to your account
2. **Click "New Repository"** (green button or + icon)
3. **Repository Settings**:
   - **Name**: `kali-baseline`
   - **Description**: `Kali Linux baseline configuration with automated setup scripts`
   - **Visibility**: Private (recommended for security configurations)
   - **Initialize**: Don't initialize with README (we already have one)

## Pushing to GitHub

After creating the repository on GitHub, run these commands:

```bash
# Add the remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/kali-baseline.git

# Rename branch to main (GitHub standard)
git branch -M main

# Push to GitHub
git push -u origin main
```

## Alternative: Using GitHub CLI

If you have GitHub CLI installed:

```bash
# Create repository and push in one command
gh repo create kali-baseline --private --source=. --remote=origin --push
```

## Repository Structure

Your repository will contain:

```
kali-baseline/
├── README.md                    # Project overview
├── SYSTEM_ANALYSIS.md          # System analysis report
├── GITHUB_SETUP.md             # This guide
├── install.sh                  # Main installation script
├── .gitignore                  # Git ignore rules
├── packages/                   # Package lists
│   ├── go-info.txt
│   └── python-packages.txt
├── configs/                    # Configuration files
│   ├── shell-configs.txt
│   └── shell-info.txt
└── scripts/                    # Installation scripts
    ├── backup-current-system.sh
    ├── install-packages.sh
    ├── install-tools.sh
    └── setup-configs.sh
```

## Using the Repository

### On a Fresh Kali Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/kali-baseline.git
cd kali-baseline

# Run the main installation script
sudo ./install.sh

# Or run individual components
./scripts/install-packages.sh
./scripts/install-tools.sh
./scripts/setup-configs.sh
```

### Updating the Repository

When you make changes to your system:

```bash
# Update package lists
./scripts/backup-current-system.sh

# Add changes to git
git add .
git commit -m "Update system configuration"
git push
```

## Security Considerations

- Keep the repository **private** to protect your system configuration
- Consider using GitHub's **secrets** for any API keys or sensitive data
- Review the `.gitignore` file to ensure sensitive files are excluded
- Use **branches** for testing new configurations before merging to main

## Benefits

✅ **Automated Setup**: Recreate your entire environment with one command  
✅ **Version Control**: Track changes to your system configuration  
✅ **Backup**: Your configuration is safely stored in the cloud  
✅ **Portable**: Use the same setup on multiple machines  
✅ **Documentation**: Everything is documented and reproducible
