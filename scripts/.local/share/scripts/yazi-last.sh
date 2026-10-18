#!/usr/bin/env bash
STATE_FILE="$HOME/.cache/${1:-yazi_last_cwd}"
TARGET_DIR="${2:-$HOME}"

if [ -f "$STATE_FILE" ]; then
    TARGET_DIR=$(cat "$STATE_FILE")
fi
if [ ! -d "$TARGET_DIR" ]; then
    TARGET_DIR="${2:-$HOME}"
fi

yazi "$TARGET_DIR" --cwd-file="$STATE_FILE"
