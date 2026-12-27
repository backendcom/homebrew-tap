# Homebrew tap

The platform's command-line client for macOS and Linux:

    brew install backendcom/tap/platform-cli

then sign in with `platform login`. Upgrade with `brew upgrade platform-cli`.

Debian and Ubuntu:

    sudo apt-get update && sudo apt-get install -y curl ca-certificates
    sudo install -d -m 0755 /etc/apt/keyrings
    sudo curl -fsSL https://packages.backend.com/platform.asc -o /etc/apt/keyrings/platform.asc
    echo "deb [signed-by=/etc/apt/keyrings/platform.asc] https://packages.backend.com/apt stable main" | sudo tee /etc/apt/sources.list.d/platform.list
    sudo apt-get update && sudo apt-get install -y platform-cli

Fedora, Rocky Linux, AlmaLinux and RHEL:

```
sudo tee /etc/yum.repos.d/platform.repo <<'REPO'
[platform]
name=Platform
baseurl=https://packages.backend.com/rpm/el/$basearch
enabled=1
gpgcheck=0
repo_gpgcheck=1
gpgkey=https://packages.backend.com/platform.asc
REPO
sudo dnf install -y platform-cli
```

Published from the platform's own repository; changes made here are overwritten.
