# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

typeset -U path PATH

[ -f ~/.secrets ] && source ~/.secrets

# Path to your oh-my-zsh installation.
type tmuxifier 1>/dev/null && eval "$(tmuxifier init -)"
alias blaze=bazel

alias csserver="ssh eh169@csserver.evansville.edu"
alias hl="git --no-pager log --graph --oneline --all --decorate -n 5"

if [[ $(uname) == 'Darwin' ]]; then
    alias vim='nvim'
    alias vi='nvim'
    alias vimdiff='nvim -d'
fi

if [ -d "/opt/homebrew/opt/ruby/bin" ]; then
    path=("/opt/homebrew/opt/ruby/bin" "$(gem environment gemdir)/bin" $path)
fi

function src() {
  source ~/.zshenv
  source ~/.zshrc
  if [ -n "$TMUX" ]; then
    tmux source-file ~/.tmux.conf
  fi
  echo "Shell configuration reloaded."
}

# Adds binding to press C-g and get the man page of 
# the current input line in a new tmux window
function man-lookup() {
    tmux new-window "man ${BUFFER%% *}"
    zle push-line
    zle accept-line
}
zle -N man-lookup man-lookup
bindkey "\eg" man-lookup

alias grc="git rebase --continue"
alias gra="git rebase --abort"
alias g-="git checkout -"
alias gs="git status"
alias gr="git review -R"
alias gstash="git stash"
alias gpop="git stash pop"

ZSH_THEME="af-magic"
HYPHEN_INSENSITIVE="true"
plugins=(git colored-man-pages)

source $ZSH/oh-my-zsh.sh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND='rg --files --no-ignore --hidden --follow -g "!{.git,node_modules}/*" 2> /dev/null'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
#bindkey '"\C-p": vim $(fzf);'
bindkey -s '\C-o' 'vim $(fzf)\n'

