#!/bin/zsh

# fzf config
export FZF_DEFAULT_OPTS=" \
    --color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8 \
    --color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
    --color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
    --color=selected-bg:#45475A \
    --color=border:#6C7086,label:#CDD6F4 \
    --height=45% \
    --min-height=12 \
    --layout=reverse \
    --border=rounded \
    --margin=1,0 \
    --padding=0,1"

# zsh-ai config
export ZSH_AI_PROVIDER="openai"
export ZSH_AI_OPENAI_URL="$OPENAI_URL"
export ZSH_AI_OPENAI_MODEL="gpt-5.6-luna"
export ZSH_AI_OPENAI_API_KEY="$OPENAI_KEY"
export ZSH_AI_OPENAI_THINKING=0
export ZSH_AI_OPENAI_REASONING_EFFORT="none"

# zsh-autosuggestions config
ZSH_AUTOSUGGEST_STRATEGY=(completion history)
ZSH_AUTOSUGGEST_USE_ASYNC=true

# fzf-tab config
zstyle ':fzf-tab:*' use-fzf-default-opts yes

# Antidote
autoload -Uz compinit

if [[ -f ~/.zcompdump && -z ~/.zcompdump(#qN.mh+24) ]]; then
    compinit -C
else
    compinit
fi

source "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/antidote/share/antidote/antidote.zsh"
antidote load

# Starship
eval "$(starship init zsh)"

# Up
source ~/Documents/Projects/launch_up.sh

# Gum theme
source ~/gum-catppuccin.sh mocha pink blue
