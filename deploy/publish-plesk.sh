#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

echo "=== Building MkDocs site (--strict) ==="
/home/tom/.local/bin/mkdocs build --strict

PLESK_HOST="${PLESK_HOST:-plesk}"
REMOTE_DIR="${REMOTE_DIR:-/var/www/vhosts/onitok.com/docs.onitok.com}"
REMOTE_OWNER="${REMOTE_OWNER:-onitok.com_iph20yrpw5o:psacln}"

echo "=== Syncing site/ -> ${PLESK_HOST}:${REMOTE_DIR}/ ==="
rsync -rlvz --no-owner --no-group --omit-dir-times --delete --exclude='.php-ini' --exclude='.php-version' "${ROOT_DIR}/site/" "${PLESK_HOST}:${REMOTE_DIR}/"

echo "=== Enforcing Plesk vhost ownership (${REMOTE_OWNER}) and permissions ==="
ssh -o BatchMode=yes "${PLESK_HOST}" "chown onitok.com_iph20yrpw5o:psaserv ${REMOTE_DIR} && chmod 750 ${REMOTE_DIR} && chown -R ${REMOTE_OWNER} ${REMOTE_DIR}/* && find ${REMOTE_DIR} -type f -exec chmod 644 {} + && find ${REMOTE_DIR} -mindepth 1 -type d -exec chmod 755 {} +"

echo "=== Live HTTPS verification (https://docs.onitok.com/) ==="
curl -sfI https://docs.onitok.com/ | head -n 6
curl -sf https://docs.onitok.com/llms.txt | head -n 4
echo "=== Published https://docs.onitok.com/ successfully ==="
