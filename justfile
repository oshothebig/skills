set shell := ["bash", "-uc"]

# Targets declared in this repository's mise.toml, so recipes leave dotfiles from other configs alone.
targets := "$(mise config get --file mise.toml dotfiles | cut -d '\"' -f 2)"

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
