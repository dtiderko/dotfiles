#!/usr/bin/env bash

green='\033[0;32m'
red='\033[0;31m'
blue='\033[0;34m'
reset='\033[0m'

ok() {
    printf "  ${green}[FOUND]${reset}   %s\n" "$1"
}

fail() {
    printf "  ${red}[MISSING]${reset} %s\n" "$1"
}

section() {
    printf "\n${blue}==> %s${reset}\n" "$1"
}

check_command() {
    if command -v "$1" &>/dev/null; then
        ok "$1"
        return 0
    else
        fail "$1"
        return 1
    fi
}

check_font() {
    local font="$1"

    if ! command -v fc-match &>/dev/null; then
        fail "fontconfig (fc-match) required to check $font"
        return 1
    fi

    local family
    family=$(fc-match -f '%{family}' "$font" 2>/dev/null)

    if [[ "${family,,}" == *"${font,,}"* ]]; then
        ok "$font font ($family)"
    else
        fail "$font font (not installed)"
    fi
}

check_font "Monocraft"

check_command direnv
check_command eza
check_command git
check_command gpg
check_command kitty
check_command nix
check_command starship
