export ZSH=${HOME}/.oh-my-zsh
export PATH="$HOME/.tmuxifier/bin:$PATH"
export PATH="$HOME/dotfiles/util:$PATH"
export PATH="$HOME/bin:$PATH"
export GOPATH=$HOME/proj/golang
export GOROOT="$(brew --prefix golang)"/libexec
export PATH=$PATH:$GOPATH/bin
export PATH=$PATH:$GOROOT/bin
. "$HOME/.cargo/env"
