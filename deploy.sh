#!/usr/bin/env bash
# QuranWise.in — deployment script
# Run locally: bash deploy.sh [version]
# Requires: SSH access configured in ~/.ssh/config or via variables below

set -e

# ── CONFIGURE THESE (from hPanel → Advanced → SSH Access) ─────────────────────
SSH_HOST="${QURANWISE_SSH_HOST:-your-server.hostinger.com}"
SSH_USER="${QURANWISE_SSH_USER:-your-username}"
SSH_PORT="${QURANWISE_SSH_PORT:-65002}"
REMOTE_PATH="${QURANWISE_REMOTE_PATH:-~/domains/quranwise.in/public_html}"
SSH_KEY="${HOME}/.ssh/quranwise_deploy"   # create with: ssh-keygen -t ed25519 -f ~/.ssh/quranwise_deploy
# ──────────────────────────────────────────────────────────────────────────────

VERSION="${1:-$(git describe --tags --abbrev=0 2>/dev/null || echo 'dev')}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

echo "==> Deploying QuranWise.in ${VERSION} @ ${TIMESTAMP}"
echo "    Target: ${SSH_USER}@${SSH_HOST}:${REMOTE_PATH}"

# Sync frontend files
rsync -avz --delete \
  -e "ssh -i ${SSH_KEY} -p ${SSH_PORT} -o StrictHostKeyChecking=no" \
  frontend/ \
  "${SSH_USER}@${SSH_HOST}:${REMOTE_PATH}/"

echo "==> Deploy complete: ${VERSION}"
