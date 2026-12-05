#!/bin/zsh

# Shell behavior
setopt AUTOCD
setopt NUMERIC_GLOB_SORT

# History
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# Default editor in terminal
export EDITOR="nvim"
export VISUAL="nvim"

# Disable vim mode in terminal
bindkey -e
