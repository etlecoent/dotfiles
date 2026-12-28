#!/bin/bash
# Installs Homebrew if missing, then installs and upgrades everything in the
# Brewfile. Safe to re-run. Never uninstalls anything.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BREW_BIN="/opt/homebrew/bin/brew"

source "$MODULE_DIR/../lib/common.sh"

install_homebrew() {
    log "Installing Homebrew"
    local installer
    installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" ||
        die "could not download the Homebrew installer"
    /bin/bash -c "$installer"
}

[[ "$(uname -s)" == "Darwin" && "$(uname -m)" == "arm64" ]] ||
    die "only macOS on Apple silicon is supported"

# A fresh install is not on PATH yet, so use the full path.
[[ -x "$BREW_BIN" ]] || install_homebrew
[[ -x "$BREW_BIN" ]] || die "brew not found after installation"
eval "$("$BREW_BIN" shellenv bash)"

# Run unattended: no "do you want to proceed?" prompts.
export HOMEBREW_NO_ASK=1

log "Updating Homebrew"
brew update

log "Installing and upgrading Brewfile packages"
brew bundle install --file="$MODULE_DIR/Brewfile"

log "Homebrew packages are up to date"
