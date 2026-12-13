#!/usr/bin/env sh

if [ -z "$HOMEBREW_PREFIX" ] && [ -f /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

