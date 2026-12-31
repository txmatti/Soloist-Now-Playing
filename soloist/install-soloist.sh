#!/usr/bin/env bash
# Installs Spotify Soloist and the third-party soloist-mpris bridge
# You will be asked for a Soloist API key and to pair the device.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../packages.sh"
[ "$(id -u)" -ne 0 ] || { echo "Run as your normal user, not root." >&2; exit 1; }

if ! systemctl --user cat soloist-mpris.service >/dev/null 2>&1; then
  pkg_install audio
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  # This is the project's combined installer: it downloads Soloist itself from Spotify
  # as well as the MPRIS bridge and the service files.
  curl --proto '=https' --proto-redir '=https' -fsSL \
    https://github.com/TobiasVeiga00/soloist-mpris/releases/latest/download/install.sh -o "$tmp/install.sh"
  bash "$tmp/install.sh"
fi