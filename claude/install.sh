#!/bin/bash
# Links the Claude Code configuration, and the shared files in ai/, into the
# home directory. Safe to re-run.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AI_DIR="$(cd "$MODULE_DIR/../ai" && pwd)"

source "$MODULE_DIR/../lib/common.sh"

require /opt/homebrew/bin/claude
# Used by statusline.sh.
require /opt/homebrew/bin/jq

# Imported by CLAUDE.md.
link_file "$AI_DIR/AGENTS.md" "$HOME/.agents/AGENTS.md"
# The whole folder, so new skills need no re-install.
link_file "$AI_DIR/skills" "$HOME/.claude/skills"

link_file "$MODULE_DIR/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
link_file "$MODULE_DIR/settings.json" "$HOME/.claude/settings.json"
link_file "$MODULE_DIR/statusline.sh" "$HOME/.claude/statusline.sh"
