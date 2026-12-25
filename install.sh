#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
DEP_DIR="${HOME}/.local/lib/iytm-deps"
APP_DIR="${HOME}/.local/share/applications"
ICON_DIR="${HOME}/.local/share/icons/hicolor/256x256/apps"
TARGET_BIN="${BIN_DIR}/iytm"
IYI_VERSION="${IYI_VERSION:-0.22.0}"

if [[ "${1:-}" == "--uninstall" ]]; then
  echo "Removing iytm..."
  rm -f "${TARGET_BIN}" "${APP_DIR}/iytm.desktop" "${ICON_DIR}/iytm.png"
  rm -rf "${DEP_DIR}"
  echo "Uninstalled binary and desktop entry."
  echo "Your library and covers remain at: ${HOME}/iytm"
  exit 0
fi

echo "==> Checking system tools..."
for cmd in curl gcc ldconfig; do
  if ! command -v "${cmd}" >/dev/null 2>&1; then
    echo "Error: '${cmd}' is required. Install with: sudo apt update && sudo apt install -y curl build-essential"
    exit 1
  fi
done

echo "==> Checking runtime libraries (X11, Cairo, FreeType, HarfBuzz, ALSA)..."
mkdir -p "${DEP_DIR}"

link_lib() {
  local soname="$1"
  local linkname="$2"
  local found
  found="$(ldconfig -p | awk -v s="${soname}" '$1 == s && $0 ~ /x86-64/ {print $NF; exit}')"
  if [[ -z "${found}" ]]; then
    found="$(ldconfig -p | awk -v s="${soname}" '$1 == s {print $NF; exit}')"
  fi
  if [[ -z "${found}" ]]; then
    return 1
  fi
  ln -sf "${found}" "${DEP_DIR}/${linkname}"
  return 0
}

MISSING_PKGS=()
link_lib "libX11.so.6" "libX11.so" || MISSING_PKGS+=("libx11-dev")
link_lib "libcairo.so.2" "libcairo.so" || MISSING_PKGS+=("libcairo2-dev")
link_lib "libfreetype.so.6" "libfreetype.so" || MISSING_PKGS+=("libfreetype-dev")
link_lib "libharfbuzz.so.0" "libharfbuzz.so" || MISSING_PKGS+=("libharfbuzz-dev")
link_lib "libasound.so.2" "libasound.so" || MISSING_PKGS+=("libasound2-dev")

if (( ${#MISSING_PKGS[@]} > 0 )); then
  echo "Missing required system libraries. Please install them first:"
  echo "  sudo apt update && sudo apt install -y ${MISSING_PKGS[*]} zenity"
  exit 1
fi

if ! command -v zenity >/dev/null 2>&1; then
  echo "Note: 'zenity' is not installed; file open/save dialogs will be unavailable unless you install it (sudo apt install -y zenity)."
fi

echo "==> Checking iyi compiler..."
if command -v iyi >/dev/null 2>&1; then
  IYI_BIN="$(command -v iyi)"
elif [[ -x "${BIN_DIR}/iyi" ]]; then
  IYI_BIN="${BIN_DIR}/iyi"
else
  echo "Installing iyi ${IYI_VERSION} to ${BIN_DIR}/iyi..."
  IYI_VERSION="${IYI_VERSION}" curl -fsSL https://raw.githubusercontent.com/iyilang/iyi/master/install.sh | sh
  IYI_BIN="${BIN_DIR}/iyi"
fi

echo "Using: $("${IYI_BIN}" --version)"

echo "==> Building iytm (release)..."
mkdir -p "${BIN_DIR}"
cd "${ROOT_DIR}"
LIBRARY_PATH="${DEP_DIR}${LIBRARY_PATH:+:${LIBRARY_PATH}}" \
  "${IYI_BIN}" build --release iytm.iyi -o "${TARGET_BIN}"
chmod +x "${TARGET_BIN}"

echo "==> Installing desktop entry and icon..."
mkdir -p "${APP_DIR}" "${ICON_DIR}"
cp "${ROOT_DIR}/assets/icon.png" "${ICON_DIR}/iytm.png"
cat > "${APP_DIR}/iytm.desktop" <<EOF
[Desktop Entry]
Name=iytm
Comment=Unofficial YouTube Music desktop player
Exec=${TARGET_BIN}
Icon=iytm
Terminal=false
Type=Application
Categories=AudioVideo;Audio;Music;Player;
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "${APP_DIR}" >/dev/null 2>&1 || true
fi

echo ""
echo "Done! Installed to: ${TARGET_BIN}"
if [[ ":${PATH}:" != *":${BIN_DIR}:"* ]]; then
  echo "Add ${BIN_DIR} to your PATH (e.g. in ~/.bashrc):"
  echo "  export PATH=\"\${HOME}/.local/bin:\${PATH}\""
fi
echo "Run with:"
echo "  ${TARGET_BIN}"
