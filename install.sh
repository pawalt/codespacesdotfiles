#!/usr/bin/env bash
set -euo pipefail

SETTINGS_DIR="$HOME/.vscode-remote/data/Machine"
mkdir -p "$SETTINGS_DIR"

cp "$(dirname "$0")/vscode/settings.json" \
   "$SETTINGS_DIR/settings.json"

while read -r extension; do
    [[ -z "$extension" ]] && continue
    code --install-extension "$extension" --force
done < "$(dirname "$0")/vscode/extensions.txt"

echo "Codespaces setup complete."
