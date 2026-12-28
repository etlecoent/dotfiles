#!/bin/bash
# Links the zsh configuration into the home directory. Safe to re-run.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$MODULE_DIR/../lib/common.sh"

require /opt/homebrew/opt/antidote/share/antidote/antidote.zsh

link_file "$MODULE_DIR/zprofile" "$HOME/.zprofile"
link_file "$MODULE_DIR/zshrc" "$HOME/.zshrc"

log "Open a new terminal to load the configuration"
