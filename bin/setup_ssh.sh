#!/usr/bin/env bash
set -euo pipefail

mkdir -p /root/.ssh

# Copy keys from persistent workspace into root (so permissions work)
cp -f /workspace/ssh/id_ed25519 /root/.ssh/id_ed25519
cp -f /workspace/ssh/id_ed25519.pub /root/.ssh/id_ed25519.pub

chmod 700 /root/.ssh
chmod 600 /root/.ssh/id_ed25519
chmod 644 /root/.ssh/id_ed25519.pub

cat >/root/.ssh/config <<'CFG'
Host github.com
  HostName github.com
  User git
  IdentityFile /root/.ssh/id_ed25519
  IdentitiesOnly yes
CFG
chmod 600 /root/.ssh/config
