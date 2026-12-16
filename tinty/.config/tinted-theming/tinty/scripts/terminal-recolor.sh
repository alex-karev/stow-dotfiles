#!/usr/bin/env bash
set -euo pipefail

# Send the generated OSC colors to terminals used by this user's apps.
colors_path="$HOME/.cache/terminal-sequences"
[[ -r "$colors_path" ]] || exit 0
shell_name="${SHELL##*/}"

while IFS= read -r pid; do
    terminal=$(readlink "/proc/$pid/fd/0") || continue
    [[ "$terminal" == /dev/pts/* && -w "$terminal" && -O "$terminal" ]] || continue
    while IFS= read -r line || [[ -n "$line" ]]; do
        printf '%b' "$line"
    done < "$colors_path" > "$terminal" || printf 'Tinty: could not recolor %s\n' "$terminal" >&2
done < <(pgrep -u "$(id -u)" -x "$shell_name|yazi|btop|tmux|pi" || true)
