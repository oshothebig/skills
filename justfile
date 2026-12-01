set shell := ["bash", "-uc"]

default:
    just --list

# Deploy the [dotfiles] entries declared in mise.toml.
install:
    mise dotfiles apply --yes

# Remove the files deployed by install; sources and mise.toml entries are kept.
uninstall:
    mise dotfiles unapply --yes

# Show what install would change without writing anything.
check:
    mise dotfiles apply --dry-run

format:
    just --fmt
