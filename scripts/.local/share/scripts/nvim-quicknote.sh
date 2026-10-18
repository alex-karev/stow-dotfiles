#!/usr/bin/env bash

QUICK_NOTE_DIR="$HOME/Data/Notes/Quick"
mkdir -p "$QUICK_NOTE_DIR"
TMPFILE="$QUICK_NOTE_DIR/Quick Note ($(date +'%Y-%m-%d %I-%M-%S %p')).md"
nvim "$TMPFILE"
