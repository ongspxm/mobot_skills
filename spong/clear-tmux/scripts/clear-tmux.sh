#!/usr/bin/env bash

if (($#)); then
    printf 'Usage: %s\n' "$0" >&2
    exit 2
fi

ids=$(tmux list-sessions -F '#{session_id}') || exit 1
if [[ -z $ids ]]; then
    printf 'No tmux sessions.\n'
    exit 0
fi

stale_ids=()
stale_roots=()
while IFS= read -r id; do
    if ! root=$(tmux display-message -p -t "$id" '#{session_path}') || [[ -z $root ]]; then
        printf 'SKIP %s: root lookup failed\n' "$id"
        continue
    fi

    if [[ -d $root ]]; then
        printf 'KEEP %s root=%q\n' "$id" "$root"
    else
        printf 'STALE %s root=%q\n' "$id" "$root"
        stale_ids+=("$id")
        stale_roots+=("$root")
    fi
done <<< "$ids"

if ((${#stale_ids[@]} == 0)); then
    printf 'No stale sessions.\n'
    exit 0
fi

failed=0
for i in "${!stale_ids[@]}"; do
    id=${stale_ids[$i]}
    if tmux kill-session -t "$id"; then
        printf 'CLOSED %s root=%q\n' "$id" "${stale_roots[$i]}"
        if tmux has-session -t "$id" 2>/dev/null; then
            printf 'VERIFY FAIL %s still exists\n' "$id"
            failed=1
        fi
    else
        printf 'FAIL %s root=%q\n' "$id" "${stale_roots[$i]}"
        failed=1
    fi
done

if ((failed)); then
    exit 1
fi
printf 'Verify passed.\n'
