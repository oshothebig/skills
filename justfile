set shell := ["bash", "-uc"]

# Targets declared in this repository's mise.toml, so recipes leave dotfiles from other configs alone.
targets := "$(mise dotfiles status --json | jq -r --arg config " + quote(justfile_directory() / "mise.toml") + " '.files[] | select(.origin.config == $config) | .target')"

default:
    just --list

# Deploy the [dotfiles] entries declared in mise.toml.
install:
    mise dotfiles apply --yes {{ targets }}

# Remove the files deployed by install; sources and mise.toml entries are kept.
uninstall:
    mise dotfiles unapply --yes {{ targets }}

# Show what install would change without writing anything.
check:
    mise dotfiles apply --dry-run {{ targets }}

format:
    just --fmt
