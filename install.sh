#!/bin/bash
# Installs or upgrades screen-off for the current user (Ubuntu, Debian, Linux Mint).
#   curl -fsSL https://raw.githubusercontent.com/Skyfury2651/ScreenOff/main/install.sh | bash
# Add "-s -- 1.0.0" after bash to install that version instead of the latest.
set -euo pipefail

TAGS='https://api.github.com/repos/Skyfury2651/ScreenOff/tags?per_page=100'
ARCHIVE=https://github.com/Skyfury2651/ScreenOff/archive/refs/tags
PACKAGES=(ddcutil python3-gi gir1.2-glib-2.0 libx11-6 libxss1 x11-xserver-utils)
RULE=/etc/udev/rules.d/60-screen-off-ddc.rules
MODULE=/etc/modules-load.d/screen-off.conf
tmp=

# Everything is in main, so a download that stops halfway runs nothing.
main() {
    if [ "$(id -u)" = 0 ]; then
        echo "Run this as your normal user, without sudo; it asks for sudo when needed." >&2
        exit 1
    fi
    if ! command -v apt-get >/dev/null; then
        echo "This installer needs apt (Ubuntu, Debian or Linux Mint)." >&2
        exit 1
    fi

    # Use the files next to this script; when piped from curl, download them.
    local src
    src=$(dirname "$(readlink -f "${BASH_SOURCE[0]:-/nonexistent}")")
    if [ ! -f "${BASH_SOURCE[0]:-}" ] || [ ! -f "$src/screen-off" ]; then
        local version=${1:-}
        version=${version#v}
        if [ -z "$version" ]; then
            version=$(curl -fsSL "$TAGS" | grep -oE '"name": *"v[0-9]+\.[0-9]+\.[0-9]+"' |
                grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | sort -V | tail -n 1) || true
            if [ -z "$version" ]; then
                echo "Could not look up the latest version on GitHub. Try again later." >&2
                exit 1
            fi
        fi
        tmp=$(mktemp -d)
        trap 'rm -rf "$tmp"' EXIT
        echo "Downloading screen-off $version..."
        curl -fsSL "$ARCHIVE/v$version.tar.gz" -o "$tmp/archive.tar.gz"
        tar -xzf "$tmp/archive.tar.gz" -C "$tmp" --strip-components=1
        src=$tmp
    fi

    # sudo is only used for what is missing, so most upgrades don't need it.
    local missing=() p
    for p in "${PACKAGES[@]}"; do
        dpkg-query -W -f='${Status}' "$p" 2>/dev/null | grep -q 'ok installed' || missing+=("$p")
    done
    if [ ${#missing[@]} -gt 0 ]; then
        echo "Installing packages: ${missing[*]}"
        sudo apt-get update </dev/null
        sudo apt-get install -y "${missing[@]}" </dev/null
    fi
    if ! cmp -s "$src/60-screen-off-ddc.rules" "$RULE" || [ ! -f "$MODULE" ]; then
        echo "Allowing your user to control the monitors..."
        sudo install -m 644 "$src/60-screen-off-ddc.rules" "$RULE"
        echo i2c-dev | sudo tee "$MODULE" >/dev/null
        sudo modprobe i2c-dev
        sudo udevadm control --reload
        sudo udevadm trigger --subsystem-match=i2c-dev
    fi

    install -D -m 755 "$src/screen-off" "$HOME/.local/bin/screen-off"
    echo "Installed: $HOME/.local/bin/screen-off"
    case ":$PATH:" in
        *":$HOME/.local/bin:"*) ;;
        *) echo "Log out and back in if the screen-off command is not found." ;;
    esac
}

main "$@"
