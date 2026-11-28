#!/usr/bin/env bash

__git_prompt_branch() {
    local branch
    branch=$(git branch --show-current 2>/dev/null) || return 0
    if [[ -n $branch ]]; then
        printf ' (%s)' "$branch"
    fi
}

PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[0m\]\[\e[33m\]$(__git_prompt_branch)\[\e[0m\]\$ '
