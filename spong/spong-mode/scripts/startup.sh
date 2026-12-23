#!/usr/bin/env bash

set -o vi
export EDITOR=vim

tmux0() {
    n="$(basename "$(realpath .)")-$(realpath . | md5sum | cut -c -7)"
    TERM=tmux-256color tmux -u new-session -As "${n//[.:]/_}"
}

if command -v fzf >/dev/null 2>&1; then
    if [[ -n ${BASH_VERSION:-} ]]; then
        eval "$(fzf --bash)"
    elif [[ -n ${ZSH_VERSION:-} ]]; then
        # shellcheck source=/dev/null
        source <(fzf --zsh)
    fi
fi

# shellcheck disable=SC2120
tmuxdel() {
    if (($#)); then
        printf 'Usage: tmuxdel\n' >&2
        return 2
    fi

    local ids
    ids=$(tmux list-sessions -F '#{session_id}') || return 1
    if [[ -z $ids ]]; then
        printf 'No tmux sessions.\n'
        return 0
    fi

    local id root failed=0 stale=0
    while IFS= read -r id; do
        if ! root=$(tmux display-message -p -t "$id" '#{session_path}') || [[ -z $root ]]; then
            printf 'SKIP %s: root lookup failed\n' "$id"
            continue
        fi

        if [[ -d $root ]]; then
            printf 'KEEP %s root=%q\n' "$id" "$root"
        else
            printf 'STALE %s root=%q\n' "$id" "$root"
            stale=1
            if tmux kill-session -t "$id"; then
                printf 'CLOSED %s root=%q\n' "$id" "$root"
                if tmux has-session -t "$id" 2>/dev/null; then
                    printf 'VERIFY FAIL %s still exists\n' "$id"
                    failed=1
                fi
            else
                printf 'FAIL %s root=%q\n' "$id" "$root"
                failed=1
            fi
        fi
    done <<< "$ids"

    if ((failed)); then
        return 1
    fi
    if ((!stale)); then
        printf 'No stale sessions.\n'
        return 0
    fi
    printf 'Verify passed.\n'
}

tuicr() {
    command tuicr --stdout "$@"
}

# git stuffz
alias gitpush="git pull --rebase && git push"
alias gwt="git worktree"
gwtadd() {
    gitbranch=${1:-$(git rev-parse --short HEAD)}
    githome=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
    gitpath=$(echo "$gitbranch" | tr -cd '[:alnum:]' | tr '[:upper:]' '[:lower:]')
    if [ -n "$1" ] && ! git show-ref --verify --quiet "refs/heads/$gitbranch"; then
        git worktree add -b "$gitbranch" "$githome/.wt-$gitpath" HEAD
    else
        git worktree add "$githome/.wt-$gitpath" "$gitbranch"
    fi
}
gwtdel() {
    local mode="-d" wt githome branch
    local flag_force=""
    while [ $# -gt 0 ]; do
        case "$1" in
            --force) flag_force="--force"; shift ;;
            -D) mode="-D"; shift ;;
            -k) mode=""; shift ;;
            -h|--help) echo "usage: gwtdel [-D|-k|--force]"; return 0 ;;
            *) echo "gwtdel: unknown flag: $1" >&2; return 2 ;;
        esac
    done
    wt=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "gwtdel: not in git repo" >&2; return 1; }
    githome=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
    if [ "$wt" = "$githome" ]; then
        echo "gwtdel: in main worktree" >&2
        return 1
    fi
    branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null || true)
    git -C "$githome" worktree remove ${flag_force:+"$flag_force"} "$wt" || return $?
    cd "$githome" || return 1
    if [ -n "$mode" ] && [ -n "$branch" ]; then
        git branch "$mode" "$branch"
    fi

    # shellcheck disable=SC2119
    tmuxdel
}

dwmloop() {
    nohup ~/.xinitrc do_loop &
}
