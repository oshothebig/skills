set shell := ["bash", "-uc"]

default:
    just --list

install:
    mise dotfiles apply --yes

uninstall:
    mise dotfiles unapply --yes

check:
    mise dotfiles apply --dry-run

format:
    just --fmt
