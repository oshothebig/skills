set shell := ["bash", "-uc"]

# Lists the targets declared in this repository's mise.toml, so recipes leave dotfiles from other configs alone.
# jq -e fails on an empty list, since mise would treat no targets as every dotfile it knows.
list-targets := "mise dotfiles status --json | jq -er --arg config " + quote(canonicalize(justfile_directory() / "mise.toml")) + " '.files[] | select(.origin.config == $config) | .target'"

default:
    just --list

# Deploy the [dotfiles] entries declared in mise.toml.
install:
    targets="$({{ list-targets }})" && mise dotfiles apply --yes $targets

# Remove the files deployed by install; sources and mise.toml entries are kept.
uninstall:
    targets="$({{ list-targets }})" && mise dotfiles unapply --yes $targets

# Show what install would change without writing anything.
check:
    targets="$({{ list-targets }})" && mise dotfiles apply --dry-run $targets

format:
    just --fmt
