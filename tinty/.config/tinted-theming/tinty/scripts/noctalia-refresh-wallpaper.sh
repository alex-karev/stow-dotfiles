#!/usr/bin/env bash
set -euo pipefail

# Keep wallpaper generation usable without a running Noctalia session.
command -v noctalia >/dev/null 2>&1 || exit 0
if ! wallpaper=$(noctalia msg wallpaper-get) || [[ -z "$wallpaper" ]]; then
    printf 'Tinty: could not read the current Noctalia wallpaper\n' >&2
    exit 1
fi

# Resolve previous refresh links back to the Gowall output image.
wallpaper=$(readlink -f -- "$wallpaper") || exit 0
[[ -f "$wallpaper" && "$wallpaper" == "$HOME/.cache/tinty-wallpapers/"* ]] || exit 0

# A new path bypasses Noctalia's unchanged-path check and texture cache.
checksum=$(sha256sum < "$wallpaper")
checksum="${checksum%% *}"
refresh_dir="$HOME/.cache/tinty-wallpaper-current/$checksum"
refresh_path="$refresh_dir/${wallpaper##*/}"
mkdir -p "$refresh_dir"
ln -sfn -- "$wallpaper" "$refresh_path"
noctalia msg wallpaper-set "$refresh_path"
