set lazy
set shell := ["bash", "-euo", "pipefail", "-c"]

# Targets declared in this repository's mise.toml, so recipes leave dotfiles from other configs alone.
# An empty list is an error, since mise would treat no targets as every dotfile it knows.
targets := shell("mise dotfiles status --json | jq -r --arg config \"$1\" '[.files[] | select(.origin.config == $config) | .target] | if length > 0 then map(@sh) | join(\" \") else error(\"no [dotfiles] declared in \" + $config) end'", canonicalize(justfile_directory() / "mise.toml"))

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
