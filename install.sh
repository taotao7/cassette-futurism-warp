#!/usr/bin/env bash
# Install Cassette Futurism themes for Warp terminal
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Detect OS and set theme directory
case "$(uname -s)" in
  Darwin)
    THEME_DIR="$HOME/.warp/themes"
    ;;
  Linux)
    THEME_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/warp-terminal/themes"
    ;;
  *)
    echo "Unsupported OS. Please copy theme files manually."
    exit 1
    ;;
esac

mkdir -p "$THEME_DIR"

cp "$SCRIPT_DIR/cassette_futurism_dark.yaml" "$THEME_DIR/"
cp "$SCRIPT_DIR/cassette_futurism_light.yaml" "$THEME_DIR/"

echo "Installed to $THEME_DIR"
echo "Open Warp → Settings → Appearance → Themes to select:"
echo "  - Cassette Futurism: Magnetic Night (dark)"
echo "  - Cassette Futurism: Beige Terminal (light)"
