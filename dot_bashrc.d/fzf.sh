#!/usr/bin/env sh

if command -v fzf >/dev/null 2>&1
then
    eval "$(fzf --bash)"

    alias pw-copy="gopass show -c \`gopass ls --flat | fzf\`"
fi
