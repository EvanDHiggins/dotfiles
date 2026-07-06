typeset -U path PATH

export ZSH=${HOME}/.oh-my-zsh
export GOPATH=$HOME/proj/golang

# Prepend custom bins to path
path=(
  "$HOME/.tmuxifier/bin"
  "$HOME/dotfiles/util"
  "$HOME/bin"
  "$GOPATH/bin"
  $path
)

[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
