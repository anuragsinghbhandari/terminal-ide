
#!/bin/bash

set -e

BACKUP_ROOT="$HOME/.terminal-ide-backup"

echo "Uninstalling Terminal IDE..."

FILES=(
    ".vimrc"
    ".tmux.conf"
    ".config/ranger/commands.py"
    ".config/ranger/rc.conf"
    ".local/bin/ide"
)

read -rp "Continue with uninstallation? (y/n): " CONFIRM

if [[ "$CONFIRM" != "y" ]]; then
    echo "Uninstallation cancelled."
    exit 0
fi

LATEST_BACKUP=""

if [ -d "$BACKUP_ROOT" ]; then
    LATEST_BACKUP=$(find "$BACKUP_ROOT" \
        -mindepth 1 -maxdepth 1 -type d |
        sort | tail -n 1)
fi

# Preserve current configurations before uninstalling
RECOVERY=$(mktemp -d "$HOME/.terminal-ide-recovery.XXXXXXXX")

for file in "${FILES[@]}"; do
    TARGET="$HOME/$file"

    if [ -e "$TARGET" ]; then
        mkdir -p "$RECOVERY/$(dirname "$file")"
        cp -a "$TARGET" "$RECOVERY/$file"
    fi

    if [ -n "$LATEST_BACKUP" ] &&
       [ -e "$LATEST_BACKUP/$file" ]; then

        mkdir -p "$(dirname "$TARGET")"
        cp -a "$LATEST_BACKUP/$file" "$TARGET"
        echo "[RESTORED] $file"

    else
        rm -f "$TARGET"
        echo "[REMOVED] $file"
    fi
done

echo ""
echo "Terminal IDE uninstalled."
echo "Previous configurations restored where available."
echo "Recovery files saved to: $RECOVERY"
echo "Vim, tmux and Ranger remain installed."
echo "Reload your shell with: source ~/.bashrc"

