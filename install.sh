#!/bin/bash
set -euo pipefail

# Ensure HOME environment variable exists
if [ -z "$HOME" ]; then
    echo "❌ ERROR: HOME environment variable is not set!" >&2
    echo "Please set it in your shell (e.g., export HOME=/home/$(whoami))" >&2
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SCRIPT="$SCRIPT_DIR/commit-craft.sh"
if [[ ! -f "$SOURCE_SCRIPT" ]]; then
    echo "❌ Could not find commit-craft.sh at $SOURCE_SCRIPT" >&2
    exit 1
fi

# Interactive path selection (default: ~/.local/bin)
echo "🚀 Select installation directory (default: ~/.local/bin)"
read -rp "Enter installation directory (press Enter for default): " input_dir
if [[ -z "$input_dir" ]]; then
    TARGET_DIR="$HOME/.local/bin"
else
    TARGET_DIR="$input_dir"
fi

# Ensure target directory exists
mkdir -p "$TARGET_DIR"
TARGET_PATH="$TARGET_DIR/commit-craft"

# Copy and set permissions
cp "$SOURCE_SCRIPT" "$TARGET_PATH"
chmod +x "$TARGET_PATH"

echo -e "✅ Installation complete!\nScript installed to: $TARGET_PATH"

# Initialize shell config file
SHELL_RC_FILE="$HOME/.bashrc"
if [[ "$SHELL" == *"zsh"* && -f "$HOME/.zshrc" ]]; then
    SHELL_RC_FILE="$HOME/.zshrc"
fi

# Check and update PATH
if ! echo ":$PATH:" | grep -q ":$TARGET_DIR:"; then
    echo -e "🔧 Added $TARGET_DIR to $SHELL_RC_FILE\n⚠️ Run 'source $SHELL_RC_FILE' or restart terminal to apply changes"
    
    if ! grep -Fq "$TARGET_DIR" "$SHELL_RC_FILE" 2>/dev/null; then
        printf 'export PATH="%s:$PATH"\n' "$TARGET_DIR" >> "$SHELL_RC_FILE"
    fi
else
    echo -e "✅ $TARGET_DIR already in PATH. You can run 'commit-craft' directly."
fi

# Usage tips
echo -e "\n✨ Usage tips:"
echo "1. Apply changes immediately: source $SHELL_RC_FILE"
echo "2. Script stored safely at: $TARGET_PATH"