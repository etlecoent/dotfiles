#!/bin/bash
# Links the git configuration into the home directory. Safe to re-run.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$MODULE_DIR/../lib/common.sh"

link_file "$MODULE_DIR/gitconfig" "$HOME/.gitconfig"
