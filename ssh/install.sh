#!/bin/bash
# Links the SSH configuration and checks that the 1Password SSH agent works.
# Safe to re-run.

set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
# Short path to the socket, used by ssh/config.
AGENT_LINK="$HOME/.1password/agent.sock"

source "$MODULE_DIR/../lib/common.sh"

# Waits until the agent answers. Having no key yet is fine.
wait_for_agent() {
    local status
    while true; do
        status=0
        SSH_AUTH_SOCK="$AGENT_LINK" ssh-add -l >/dev/null 2>&1 || status=$?

        case "$status" in
            0)
                log "1Password SSH agent is working"
                return
                ;;
            1)
                log "1Password SSH agent is working, but offers no key yet"
                return
                ;;
        esac

        log "Cannot reach the 1Password SSH agent at:"
        echo "    $AGENT_SOCK"
        echo "    Open 1Password, sign in, then turn on"
        echo "    Settings > Developer > Use the SSH agent."
        read -r -p "Press Enter to check again (Ctrl-C to quit) " ||
            die "1Password SSH agent is not ready"
    done
}

require /Applications/1Password.app

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
link_file "$MODULE_DIR/config" "$HOME/.ssh/config"
# The socket only exists once the agent is on, so it is not required yet.
link_file --allow-missing "$AGENT_SOCK" "$AGENT_LINK"

wait_for_agent

log "To confirm GitHub accepts your key, run: ssh -T git@github.com"
