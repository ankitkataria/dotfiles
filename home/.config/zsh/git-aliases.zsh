# Git shortcuts, loaded from ~/.zshrc. Backed up by ./dot, so keep secrets out of here.
alias gs='git status -sb'              # short status, with branch
alias gd='git diff'                    # unstaged changes
alias gds='git diff --staged'          # what you're about to commit
alias ga='git add'
alias gc='git commit'                  # gc -m "message"
alias gco='git checkout'               # gco branch
alias gcb='git checkout -b'            # create a branch and switch to it
alias gl='git pull'
alias gp='git push'
alias glog='git log --oneline --graph -20'
