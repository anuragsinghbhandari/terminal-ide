
#!/bin/bash

set -e

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.terminal-ide-backup/$(date +%Y%m%d-%H%M%S)"

echo "Installing Terminal IDE..."


DEPENDENCIES=(tmux vim ranger)
MISSING=()

echo "Checking dependencies..."

for dep in "${DEPENDENCIES[@]}"; do
    if command -v "$dep" >/dev/null 2>&1; then
        echo "[OK] $dep"
    else
        echo "[MISSING] $dep"
        MISSING+=("$dep")
    fi
done

if [ "${#MISSING[@]}" -gt 0 ]; then

    if ! command -v apt-get >/dev/null 2>&1; then
        echo "Please install: ${MISSING[*]}"
        exit 1
    fi

    echo "Installing: ${MISSING[*]}"

    if ! sudo apt-get install -y "${MISSING[@]}"; then

        echo "Installation failed. Updating package lists..."

        if ! sudo apt-get update; then
            echo "Warning: Some package repositories failed."
        fi

        if ! sudo apt-get install -y "${MISSING[@]}"; then
            echo "Unable to install required dependencies."
            echo "Please install manually: ${MISSING[*]}"
            exit 1
        fi
    fi
fi

for dep in "${DEPENDENCIES[@]}"; do
    if ! command -v "$dep" >/dev/null 2>&1; then
        echo "Error: $dep is unavailable."
        exit 1
    fi
done

echo "All dependencies are ready."
mkdir -p ~/.vim/{swap,backup,undo}
chmod 700 ~/.vim/{swap,backup,undo}

mkdir -p ~/.config/ranger
mkdir -p ~/.local/bin
mkdir -p "$BACKUP"

install_config() {
    local src="$1"
    local dest="$2"
    local relative="${dest#"$HOME"/}"

    if [ -e "$dest" ]; then
        mkdir -p "$BACKUP/$(dirname "$relative")"
        cp -a "$dest" "$BACKUP/$relative"
    fi

    cp "$src" "$dest"
}

install_config "$ROOT/config/vimrc" "$HOME/.vimrc"
install_config "$ROOT/config/tmux.conf" "$HOME/.tmux.conf"

install_config "$ROOT/config/ranger/commands.py" \
    "$HOME/.config/ranger/commands.py"

install_config "$ROOT/config/ranger/rc.conf" \
    "$HOME/.config/ranger/rc.conf"

install_config "$ROOT/bin/ide" "$HOME/.local/bin/ide"

chmod +x ~/.local/bin/ide

PATH_LINE='export PATH="$HOME/.local/bin:$PATH"'

if ! grep -Fxq "$PATH_LINE" ~/.bashrc 2>/dev/null; then
    printf '\n%s\n' "$PATH_LINE" >> ~/.bashrc
fi

echo "Installation complete."
echo "Existing configurations backed up to $BACKUP"
echo "Run: source ~/.bashrc"
echo "Then type: ide"

