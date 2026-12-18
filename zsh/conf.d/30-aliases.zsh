#!/bin/zsh

alias -- -="cd -" # Use "-" as "cd -"

alias reload="source ~/.zshrc"
alias vim="nvim"

alias ls="eza -1 -F --color=auto --hyperlink --icons=auto"
alias ll="eza -lF --color=auto --hyperlink --icons=auto"
alias la="eza -a1 -F --color=auto --hyperlink --icons=auto"
alias tree="eza --tree --color=auto --hyperlink --icons=auto"
alias cat="bat -pp --theme='Catppuccin Mocha'"

alias ssh='ghostty +ssh --ssh=/opt/homebrew/bin/ssh --'
alias ssh-keygen="/opt/homebrew/bin/ssh-keygen"
alias ssh-agent="/opt/homebrew/bin/ssh-agent"

alias cse="cd ~ && cseunmount; csemount; cd cse && explore ."

alias install_up="curl https://raw.githubusercontent.com/shannonmoeller/up/master/up.sh -o ~/Documents/Projects/launch_up.sh"
alias install_gum_theme="wget https://raw.githubusercontent.com/holo96/catppuccin-gum/refs/heads/main/gum-catppuccin.sh -O ~/gum-catppuccin.sh"
alias upgrade="mas update && brew upgrade && pnpm update -g && uv tool upgrade --all && antidote update && install_up && install_gum_theme"

findpy() {
    if [ -f .venv/bin/activate ]; then
        source .venv/bin/activate
        echo "Using project virtual environment!"
    else
        if command -v deactivate; then
            deactivate
        fi

        echo "Using system Python!"
    fi
}

explore() {
    local target_dir=$1

    if [ ! -d "$target_dir" ]; then
        echo "Error: Directory '$target_dir' does not exist :p"
        return 1
    fi

    cd $target_dir || return 1

    local selection
    selection=$(gum file --directory --padding="1")

    if [ -d "$selection" ]; then
        cd "$selection" && nvim .
    elif [ -f "$selection" ]; then
        nvim "$selection"
    else
        echo "U didn't select anything :c"
    fi
}
