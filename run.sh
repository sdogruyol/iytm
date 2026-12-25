#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALLED_BIN="${HOME}/.local/bin/iytm"
LOCAL_BIN="${ROOT_DIR}/iytm_bin"
DEP_DIR="${HOME}/.local/lib/iytm-deps"

if [[ -x "${LOCAL_BIN}" ]]; then
  exec "${LOCAL_BIN}" "$@"
elif [[ -x "${INSTALLED_BIN}" ]]; then
  exec "${INSTALLED_BIN}" "$@"
fi

echo "iytm binary not built yet; running install.sh first..."
"${ROOT_DIR}/install.sh"
exec "${INSTALLED_BIN}" "$@"
