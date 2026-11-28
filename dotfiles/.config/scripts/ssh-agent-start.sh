#!/usr/bin/env bash
set -uo pipefail

SOCK="$HOME/.ssh/agent/s.odyssey"
mkdir -p "$(dirname "$SOCK")"

SSH_AUTH_SOCK="$SOCK" ssh-add -l >/dev/null 2>&1
rc=$?
if [[ $rc -eq 0 || $rc -eq 1 ]]; then
    exit 0
fi

[[ -S "$SOCK" ]] && rm -f "$SOCK"
ssh-agent -a "$SOCK" >/dev/null
