#########################################
#              Import                   #
#########################################

source $HOME/.config/zsh/alias.zsh
source $HOME/.config/zsh/prompt.zsh

# plugins
source $HOME/.config/zsh/plugins/history-search.zsh
source $HOME/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOME/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

fpath=($HOME/.config/zsh/plugins/zsh-completions/src $fpath)

#########################################
#              Setup                    #
#########################################

HISTFILE=~/.config/zsh/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -e

zstyle :compinstall filename '/home/Kanade/.config/zsh/.zshrc'

autoload -Uz compinit
compinit

# setting
setopt autocd
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS


#########################################
#           Environment                 #
#########################################

export PATH=~/bin:$PATH:~/.config/zsh/scripts

# History search
HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1
HISTORY_SUBSTRING_SEARCH_PREFIXED=1
unset HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND="fg=red,bold"
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_TIMEOUT=0.2

# Syntax highlight
ZSH_HIGHLIGHT_STYLES[path]='fg=blue'


#########################################
#                 keymap                #
#########################################

bindkey ^j history-substring-search-up
bindkey ^k history-substring-search-down
bindkey "^[l" forward-char
bindkey "^[h" backward-char
bindkey "^[b" backward-word
bindkey "^[p" forward-word
