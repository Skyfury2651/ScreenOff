#!/bin/bash
# Installs screen-off for the current user (Ubuntu, Debian, Linux Mint).
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

if [ "$(id -u)" = 0 ]; then
    echo "Run this as your normal user; it asks for sudo when needed." >&2
    exit 1
fi

sudo apt-get install -y ddcutil python3-gi gir1.2-glib-2.0 libx11-6 libxss1
sudo install -m 644 60-screen-off-ddc.rules /etc/udev/rules.d/60-screen-off-ddc.rules
sudo modprobe i2c-dev
echo i2c-dev | sudo tee /etc/modules-load.d/screen-off.conf >/dev/null
sudo udevadm control --reload
sudo udevadm trigger --subsystem-match=i2c-dev
install -D -m 755 screen-off "$HOME/.local/bin/screen-off"

echo "Installed: $HOME/.local/bin/screen-off"
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) echo "Log out and back in if the screen-off command is not found." ;;
esac
