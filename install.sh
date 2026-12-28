#!/bin/bash
# Runs the module installers. Safe to re-run.
# Usage: ./install.sh [module...]   (no argument: every module)

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$DOTFILES_DIR/lib/common.sh"

# Order matters: brew installs what the others use, and ssh comes last because
# it may wait for you to turn on the 1Password agent.
MODULES=(brew git ghostty starship zsh claude ssh)

selected=("$@")
[[ $# -gt 0 ]] || selected=("${MODULES[@]}")

# Reject typos before installing anything.
for module in "${selected[@]}"; do
    [[ " ${MODULES[*]} " == *" $module "* ]] ||
        die "unknown module: $module (choose from: ${MODULES[*]})"
done

# Always run in the order of MODULES, whatever order was typed.
for module in "${MODULES[@]}"; do
    [[ " ${selected[*]} " == *" $module "* ]] || continue
    log "Installing $module"
    "$DOTFILES_DIR/$module/install.sh" || die "$module install failed"
done

log "Done. Open a new terminal to load any new configuration."
