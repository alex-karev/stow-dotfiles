#!/usr/bin/env bash
SHELL_BASE="${SHELL##*/}"
COLORS_PATH="$HOME/.cache/terminal-sequences"
if [ -f "$COLORS_PATH" ]; then
  for i in $(pgrep -x "$SHELL_BASE|yazi|btop|tmux"); do
    while IFS= read -r line || [[ -n "$line" ]]; do
      printf "$line" >> /proc/$i/fd/0
    done < "$COLORS_PATH"
  done
fi
