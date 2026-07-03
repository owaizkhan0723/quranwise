#!/usr/bin/env bash
# QuranWise.in — deployment script
# Run locally: bash deploy.sh [version]
# Requires: SSH access configured in ~/.ssh/config or via variables below

set -e

# ── SERVER CREDENTIALS ────────────────────────────────────────────────────────
SSH_HOST="${QURANWISE_SSH_HOST:-185.232.14.29}"
SSH_USER="${QURANWISE_SSH_USER:-u102340773}"
SSH_PORT="${QURANWISE_SSH_PORT:-65002}"
REMOTE_PATH="${QURANWISE_REMOTE_PATH:-~/domains/quranwise.in/public_html}"
SSH_KEY="${HOME}/.ssh/quranwise_deploy"
# ──────────────────────────────────────────────────────────────────────────────

VERSION="${1:-$(git describe --tags --abbrev=0 2>/dev/null || echo 'dev')}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

echo "==> Deploying QuranWise.in ${VERSION} @ ${TIMESTAMP}"
echo "    Target: ${SSH_USER}@${SSH_HOST}:${REMOTE_PATH}"

SSH_CMD="ssh -i ${SSH_KEY} -p ${SSH_PORT} -o StrictHostKeyChecking=no"

# Sync frontend files (exclude the /api folder which is managed separately)
rsync -avz --delete \
  --exclude='/api' \
  -e "${SSH_CMD}" \
  frontend/ \
  "${SSH_USER}@${SSH_HOST}:${REMOTE_PATH}/"

# Sync PHP API (exclude config.php to protect credentials)
rsync -avz \
  --exclude='config.php' \
  -e "${SSH_CMD}" \
  backend/api/ \
  "${SSH_USER}@${SSH_HOST}:${REMOTE_PATH}/api/"

echo "==> Deploy complete: ${VERSION}"
echo "    NOTE: If first deploy, upload backend/api/config.php manually with DB credentials."
