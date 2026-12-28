# Helpers shared by the install scripts. Source this file, do not run it.

log() { printf '==> %s\n' "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

# Usage: link_file [--allow-missing] [--no-backup] <source> <dest>
# Makes <dest> a symlink to <source>. By default <source> must exist, and
# whatever is at <dest> is renamed before linking.
#   --allow-missing  link even if <source> does not exist yet
#   --no-backup      do not rename: an existing symlink is replaced, but a
#                    real file or directory stops the script
link_file() {
    local require_source=true backup=true
    while [[ "${1:-}" == --* ]]; do
        case "$1" in
            --allow-missing) require_source=false ;;
            --no-backup) backup=false ;;
            *) die "link_file: unknown option $1" ;;
        esac
        shift
    done
    local src="$1" dest="$2" saved

    if [[ "$require_source" == true && ! -e "$src" ]]; then
        die "missing source file: $src"
    fi

    if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
        log "Already linked: $dest"
        return
    fi

    mkdir -p "$(dirname "$dest")"
    if [[ -e "$dest" || -L "$dest" ]]; then
        if [[ "$backup" == true ]]; then
            saved="$dest.backup-$(date +%Y%m%d%H%M%S)"
            mv "$dest" "$saved"
            log "Existing $dest moved to $saved"
        elif [[ ! -L "$dest" ]]; then
            die "$dest already exists and is not a symlink"
        fi
    fi

    ln -sfn "$src" "$dest"
    log "Linked $dest -> $src"
}

# Stops the script if $1 is not installed, meaning the path does not exist.
require() {
    [[ -e "$1" ]] || die "missing $1. Run the brew module first: ./install.sh brew"
}
