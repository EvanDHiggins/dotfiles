#!/bin/bash

echo "Unlinking dotfiles..."
unlink ${HOME}/.zshrc
unlink ${HOME}/.zshenv
unlink ${HOME}/.tmux.conf
unlink ${HOME}/.config/nvim/init.vim

function deletepath {
    if [ -e "$1" ]; then
        echo "About to delete $1"
        read -p "Would you like to continue? [Y/n] " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]?$ ]]; then
            echo "Deleting $1"
            rm -rf "$1"
        fi
    fi
}

deletepath ${HOME}/.vim-install
deletepath ${HOME}/.oh-my-zshrc


