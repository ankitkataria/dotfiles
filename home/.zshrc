# Essential zsh settings. Not managed by ./dot: update and commit by hand.

export LANG="en_US.UTF-8"
export EDITOR="vim"
bindkey -e   # keep Ctrl-A / Ctrl-E even though EDITOR is vim

# User-installed programs (herdr, claude, aerospace)
typeset -U path
path=("$HOME/.local/bin" $path)

# Aliases
alias rm='rm -i'
alias mv='mv -i'
alias cp='cp -i'
alias ll='ls -alh'

# History, shared between windows
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

# Tab completion, ignoring case
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'
