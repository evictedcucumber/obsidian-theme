set shell := ["bash", "-euo", "pipefail", "-c"]
set positional-arguments

# Machine-specific settings such as VAULT (not committed).
import? 'local.just'

# List recipes
default:
    @just --list

# Build CSS
build:
    sass src/base.scss theme.css --no-source-map --no-charset

# Copy the theme into a vault (default: $VAULT), alongside any other installed themes
install vault="": build
    #!/usr/bin/env bash
    set -euo pipefail
    vault="${1:-${VAULT:-}}"
    if [[ -z "$vault" ]]; then
        echo 'Pass a vault, e.g. just install "/mnt/c/Users/me/Documents/Vault" (or set VAULT in local.just)' >&2
        exit 1
    fi
    if [[ ! -d "$vault/.obsidian" ]]; then
        echo "$vault is not an Obsidian vault" >&2
        exit 1
    fi
    theme_name=$(sed -n 's/.*"name": *"\([^"]*\)".*/\1/p' manifest.json)
    dest="$vault/.obsidian/themes/$theme_name"
    mkdir -p -- "$dest"
    cp -- theme.css manifest.json "$dest/"
