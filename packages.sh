# Sourced by the install scripts: installs packages with apt, dnf or pacman.
# Usage: pkg_install app    (now-playing view, playerctl, CEC tools)
#        pkg_install audio  (what Soloist needs)
pkg_install() {
  local pm
  for pm in apt-get dnf pacman; do command -v "$pm" >/dev/null 2>&1 && break; pm=""; done
  case "$pm:$1" in
    apt-get:app)   sudo apt-get update && sudo apt-get install -y python3-pyqt6 qt6-wayland playerctl v4l-utils ;;
    apt-get:audio) sudo apt-get install -y curl pipewire-pulse avahi-daemon ;;
    dnf:app)       sudo dnf install -y python3-pyqt6 qt6-qtwayland playerctl v4l-utils ;;
    dnf:audio)     sudo dnf install -y curl pipewire-pulseaudio avahi ;;
    pacman:app)    sudo pacman -S --needed --noconfirm python-pyqt6 playerctl v4l-utils ;;
    pacman:audio)  sudo pacman -S --needed --noconfirm curl pipewire-pulse avahi ;;
    *) echo "No apt, dnf or pacman found. Install the packages listed in packages.sh by hand." >&2; return 1 ;;
  esac
}
