#! /usr/bin/env bash

UNINSTALL_SCRIPT="echo 'Uninistalling dotfiles files'"

# install config dir
cd config
mkdir -p ~/.config
for dir in *; do
    full_dir=$(realpath $dir)
    rm -rf ~/.config/$dir
    ln -s -t ~/.config/ $full_dir
    UNINSTALL_SCRIPT="$UNINSTALL_SCRIPT; rm ~/.config/$dir"
done
cd ..

# some bash stuff to add
cat <<'EOF' >>~/.dotfiles_bashrc
# init bash style and direnv
eval "$(starship init bash)"
eval "$(direnv hook bash)"

# add some aliases
alias vi="nvim ."
alias ll="eza -l"
alias la="eza -la"
alias ls="eza"
alias ..="cd .."

# config bash
export EDITOR="nvim"
export HISTCONTROL="ignoredups"

# add local binaries
mkdir -p $HOME/.local/bin
PATH=$PATH:$HOME/.local/bin
EOF
if [ ! -f ~/.bashrc ]; then touch ~/.bashrc; fi
echo ". \$HOME/.dotfiles_bashrc" >>~/.bashrc
UNINSTALL_SCRIPT="$UNINSTALL_SCRIPT; sed -i '/^\. \$HOME\/\.dotfiles_bashrc/d' ~/.bashrc"
UNINSTALL_SCRIPT="$UNINSTALL_SCRIPT; rm ~/.dotfiles_bashrc"

nix profile add ./nixvim/
UNINSTALL_SCRIPT="$UNINSTALL_SCRIPT; nix profile remove nixvim --extra-experimental-features nix-command --extra-experimental-features flakes"

UNINSTALL_SCRIPT="$UNINSTALL_SCRIPT; rm uninstall.sh"
echo "$UNINSTALL_SCRIPT" >uninstall.sh
chmod +x uninstall.sh
