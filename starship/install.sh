#!/bin/bash
# Links the Starship configuration into the home directory. Safe to re-run.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$MODULE_DIR/../lib/common.sh"

require /opt/homebrew/bin/starship

link_file "$MODULE_DIR/starship.toml" "$HOME/.config/starship.toml"
