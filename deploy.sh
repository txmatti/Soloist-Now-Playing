#!/usr/bin/env bash
# Installs Soloist with its MPRIS bridge, the now-playing view, the playback watcher and CEC wake. Run as your normal user.
set -euo pipefail
[ "$(id -u)" -ne 0 ] || { echo "Run as your normal user, not root." >&2; exit 1; }
cd "$(dirname "${BASH_SOURCE[0]}")"
BIN="$HOME/.local/bin" UNITS="$HOME/.config/systemd/user"

. ./packages.sh
pkg_install app

bash soloist/install-soloist.sh

mkdir -p "$BIN" "$UNITS"
for f in bin/*; do
  dest="$BIN/${f##*/}"
  if [ -f "$dest" ] && ! cmp -s "$f" "$dest"; then cp "$dest" "$dest.bak"; fi
  install -m 755 "$f" "$dest"
done
install -m 644 systemd/*.service "$UNITS/"

systemctl --user daemon-reload
systemctl --user enable couch-cec.service playback-watcher.service
systemctl --user restart couch-cec.service playback-watcher.service

playerctl -l 2>/dev/null | grep -q '^soloist' || \
  echo "Note: no 'soloist' MPRIS player is visible. Check that Soloist and its MPRIS bridge are running."
echo "Done."
