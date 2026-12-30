#!/usr/bin/env bash
set -euo pipefail

readonly REPO_DIR=/home/azureuser/doc-status
readonly REPO_URL=https://github.com/szeyoong-low/doc-status.git

# Wait for data disk mount to be completed, in case the VM was just created
cloud-init status --wait

[[ -d "$REPO_DIR/.git" ]] || git clone "$REPO_URL" "$REPO_DIR"
cd "$REPO_DIR"
git fetch origin
git checkout --detach "${COMMIT_SHA:?must be passed as a Run Command parameter}"

./scripts/deploy-observability-stack.sh
