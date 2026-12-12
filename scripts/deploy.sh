#!/bin/sh
# Syncs the built site (_site/) to DreamHost. Run via `yarn deploy`, which
# builds first. Remote files not present locally are deleted, except dotfiles.
# Override the target with DEPLOY_USER / DEPLOY_HOST / DEPLOY_DIR.
set -eu

DEPLOY_USER=${DEPLOY_USER:-kplawver}
DEPLOY_HOST=${DEPLOY_HOST:-art.lawver.net}
DEPLOY_DIR=${DEPLOY_DIR:-lols.lawver.net}

cd "$(dirname "$0")/.."

[ -f _site/index.html ] || { echo "_site/index.html missing; build first" >&2; exit 1; }

# --exclude='.*' both skips local dotfiles and protects remote ones from --delete.
rsync -avz --delete --exclude='.*' _site/ "${DEPLOY_USER}@${DEPLOY_HOST}:${DEPLOY_DIR}/"
