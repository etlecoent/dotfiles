#!/bin/bash
# Lists symlinks pointing into this repository as "link -> target". Read-only.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO_REAL="$(cd "$REPO_DIR" && pwd -P)"

source "$REPO_DIR/lib/common.sh"

usage() {
    cat <<USAGE
Usage: ${0##*/} [-A] [-a | -b] [directory]
Lists symlinks under <directory> (default: your home folder, without
~/Library) that point into $REPO_DIR.
By default only active links (the target exists) are shown.
  -a  all links, active and broken
  -b  broken links only
  -A  any target, not only this repository (use with / for the whole computer)
Folders you are not allowed to read are skipped.
USAGE
}

mode=active
any=false
while getopts ':Aabh' opt; do
    case "$opt" in
        A) any=true ;;
        a) mode=all ;;
        b) mode=broken ;;
        h) usage; exit 0 ;;
        *) die "unknown option -$OPTARG (see -h)" ;;
    esac
done
shift $((OPTIND - 1))

[[ $# -le 1 ]] || die "expected at most one directory (see -h)"
root="${1:-$HOME}"
[[ -d "$root" ]] || die "not a directory: $root"
# Resolve a symlinked root, which find would otherwise not enter.
root="$(cd "$root" && pwd -P)"

# True if the target of symlink $1 is inside this repository.
in_repo() {
    local target dir
    target="$(readlink "$1")"
    if [[ "$target" != /* ]]; then
        # Relative to the link's folder. Normalize it if the parent exists.
        target="${1%/*}/$target"
        if dir="$(cd "${target%/*}" 2>/dev/null && pwd -P)"; then
            target="$dir/${target##*/}"
        fi
    fi
    [[ "$target/" == "$REPO_DIR/"* || "$target/" == "$REPO_REAL/"* ]]
}

# /System/Volumes shows the data volume a second time, /Volumes holds external
# and network disks, /dev is virtual, ~/Library is large and app-managed. To scan one, pass it as <directory>.
# find exits non-zero on unreadable folders, hence "|| true".
{ find "$root" \
    \( -path /System/Volumes -o -path /Volumes -o -path /dev -o -path "$HOME/Library" \) \
    ! -path "$root" -prune \
    -o -type l -print0 2>/dev/null || true; } |
    while IFS= read -r -d '' link; do
        case "$mode" in
            active) [[ -e "$link" ]] || continue ;;
            broken) [[ ! -e "$link" ]] || continue ;;
        esac
        [[ "$any" == true ]] || in_repo "$link" || continue
        printf '%s -> %s\n' "$link" "$(readlink "$link")"
    done
