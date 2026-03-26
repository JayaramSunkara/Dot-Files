############################
# PATH
############################

export PATH="$HOME/.local/bin:$HOME/bin:/usr/local/bin:$PATH"

###########################
# User scripts
###########################

export PATH="$HOME/.local/bin/scripts:$PATH"


############################
# OH MY ZSH
############################

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""   # Using Starship instead

plugins=(git)

source $ZSH/oh-my-zsh.sh


############################
# STARSHIP PROMPT
############################

eval "$(starship init zsh)"


############################
# HISTORY CONFIG (IMPORTANT)
############################

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY
setopt EXTENDED_HISTORY


############################
# COMPLETION
############################

autoload -Uz compinit
compinit


############################
# EDITOR
############################

export EDITOR="nvim"
export VISUAL="nvim"


############################
# ALIASES
############################

alias ll='ls -lah --color=auto'
alias cls='clear'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gl='git log --oneline --graph --decorate'
alias gp='git push'
alias ..='cd ..'
alias ...='cd ../..'


############################
# PROMPT PERFORMANCE
############################

setopt NO_BEEP
setopt AUTO_CD
setopt CORRECT


############################
# LOAD CUSTOM (OPTIONAL)
############################

if [ -d "$HOME/.zsh_custom" ]; then
  for file in "$HOME/.zsh_custom"/*.zsh; do
    [ -r "$file" ] && source "$file"
  done
fi
