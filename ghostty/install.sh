#!/bin/bash
# Links the Ghostty configuration into the home directory. Safe to re-run.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$MODULE_DIR/../lib/common.sh"

require /Applications/Ghostty.app

link_file "$MODULE_DIR/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
