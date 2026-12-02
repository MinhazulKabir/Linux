#!/usr/bin/env bash
# Modern Bangla Avro Phonetic + Bengali Fonts installer for Debian/Ubuntu/Deepin/Mint
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_DEB="${SCRIPT_DIR}/avro_2.0-1_all.deb"
AVRO_V21_URL="https://github.com/maateen/avro/releases/download/v2.1/avro_2.1-3_all.deb"

if [[ "${EUID}" -eq 0 ]]; then
  echo "Error: Do not run this script with sudo." >&2
  echo "Run it as your normal desktop user so IBus and dconf configure your user session:" >&2
  echo "  ./Avro-Deepin.sh" >&2
  exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
  echo "Error: This script supports Debian/Ubuntu/Deepin-based systems with apt-get." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

append_line_if_missing() {
  local line="$1"
  local file="$2"
  touch "$file"
  if ! grep -qxF "$line" "$file"; then
    printf '%s\n' "$line" >> "$file"
  fi
}

echo "[1/5] Updating package lists..."
sudo apt-get update

echo "[2/5] Installing IBus framework and Bengali fonts..."
sudo apt-get install -y ibus ibus-m17n im-config dconf-cli fonts-beng fonts-noto-core curl

echo "[3/5] Installing Avro Phonetic (ibus-avro)..."
if apt-cache show ibus-avro >/dev/null 2>&1; then
  sudo apt-get install -y ibus-avro
else
  echo "ibus-avro not found in apt repositories; trying official GitHub release v2.1..."
  if curl -fL --retry 3 --connect-timeout 15 -o "${TMP_DIR}/avro.deb" "$AVRO_V21_URL"; then
    sudo apt-get install -y "${TMP_DIR}/avro.deb"
  elif [[ -f "$LOCAL_DEB" ]]; then
    echo "Download failed; falling back to bundled local package: ${LOCAL_DEB}"
    sudo apt-get install -y "$LOCAL_DEB"
  else
    echo "Error: Unable to install ibus-avro from apt, GitHub, or local .deb." >&2
    exit 1
  fi
fi

echo "[4/5] Configuring IBus input method..."
im-config -n ibus || true

if [[ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]] && command -v dconf >/dev/null 2>&1; then
  dconf write /desktop/ibus/general/enable-by-default true || true
  dconf write /desktop/ibus/general/use-system-keyboard-layout true || true
fi

# On X11/Deepin sessions, export IBus environment variables if not on Wayland
if [[ "${XDG_SESSION_TYPE:-x11}" != "wayland" ]]; then
  XPROFILE="${HOME}/.xprofile"
  append_line_if_missing 'export GTK_IM_MODULE=ibus' "$XPROFILE"
  append_line_if_missing 'export XMODIFIERS=@im=ibus' "$XPROFILE"
  append_line_if_missing 'export QT_IM_MODULE=ibus' "$XPROFILE"
fi

echo "[5/5] Restarting IBus daemon if active..."
if command -v ibus >/dev/null 2>&1 && pgrep -u "${USER:-$(id -un)}" -x ibus-daemon >/dev/null 2>&1; then
  ibus restart || true
fi

echo ""
echo "Done! Next steps:"
echo "  1. Log out and log back in (or restart your computer)."
echo "  2. Open Settings -> Keyboard -> Input Sources -> Add (+) -> Bangla -> Bangla (Avro Phonetic)."
echo "  Tip: On modern Ubuntu/Debian, you can also explore OpenBangla Keyboard (https://openbangla.github.io/)."
