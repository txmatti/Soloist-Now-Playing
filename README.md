# Soloist Now-Playing

Based on the [soloist-mpris](https://github.com/TobiasVeiga00/soloist-mpris) project.
1. Installs Spotify Soloist to make the PC function as a Spotify compatible stream target, with MPRIS
2. Creates a lightweight PyQt based now-playing view with album art and progress bar, much like Spotify on TV
3. Initializes systemd services to track what is playing, open/close the now-playing app, and communicate to your TV with CEC

![Soloist Now-Playing view showcase](Screenshot.png)

Written for Debian trixie + Plasma 6. Tested on a Dell Optiplex 3000 Micro and a Philips TV (non-smart).
The install script also handles `dnf` and `pacman` (untested). Should work on GNOME and maybe other DEs (untested).

## Spotify

`deploy.sh` installs Spotify Soloist and the third-party
[soloist-mpris](https://github.com/TobiasVeiga00/soloist-mpris) bridge if the bridge is missing.
The bridge is what makes `playerctl -p soloist` work. You need a Soloist API key. [Get it here.](https://developer.spotify.com/personal/documentation/soloist)
To update it, run its `install.sh` again.

## Install

Download and unzip the repository.

    bash deploy.sh

Run it as your normal user. It is safe to re-run; changed files are kept as `*.bak`.

## Use

- The view opens when Spotify plays and closes after 60 s without playback (`IDLE_LIMIT`).
- `~/.local/bin/now-playing-toggle` shows or hides it; bind it to a KDE shortcut.
- Keys: Space play/pause, Left/Right previous/next, Up/Down volume, Esc close.
**Do note: Not many PC video cards appear to support CEC. You may need a separate USB-HDMI-CEC injector**
- If your PC and TV support HDMI CEC, the TV will wake and switch source to the PC when playback starts.
	- The TV sees the PC as "Media PC" (`CEC_NAME` in `~/.config/couch.env`). Playback can be controlled with the remote controller.

## Troubleshooting

    journalctl --user -u soloist -u soloist-mpris -u playback-watcher -u couch-cec -f
    playerctl -l
    ~/.local/bin/couch-cec status
