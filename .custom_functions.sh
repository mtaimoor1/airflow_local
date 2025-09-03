#!/bin/bash
# Function to replace "cd ../../"
bk() {
    local count=$1
    if [[ -z "$count" ]]; then
        count=1
    fi
    local path=""
    for ((i=0; i<count; i++)); do
        path="../$path"
    done
    cd "$path"
}

# Function to select and activate a pyenv environment
penvs() {
    local env=$(pyenv virtualenvs --bare | fzf --height 40% --reverse --prompt="Select a pyenv environment: ")

    if [[ -n "$env" ]]; then
        pyenv activate "$env"
        echo "Activated pyenv environment: $env"
    else
        echo "No environment selected."
    fi
}

# change directory
cdd() {
    local dir
    dir=$(find . -maxdepth 1 -type d -not -name '.' | sed 's|^\./||' |  fzf --height 40% --reverse) && cd "$dir"
}
