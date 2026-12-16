#!/usr/bin/env bash
set -euo pipefail

# Recolor the original wallpapers without modifying the source directory.
source_dir="$HOME/Pictures/Wallpapers"
output_dir="$HOME/.cache/tinty-wallpapers"

if ! command -v gowall >/dev/null 2>&1; then
    printf 'Tinty: gowall is not installed or not on PATH\n' >&2
    exit 1
fi
if [[ ! -d "$source_dir" ]]; then
    printf 'Tinty: wallpaper directory does not exist: %s\n' "$source_dir" >&2
    exit 1
fi

# Serialize conversions, including manual runs of this hook.
mkdir -p "$output_dir"
exec 9> "$HOME/.cache/tinty-wallpapers.lock"
flock 9

printf 'Tinty: recoloring wallpapers into %s\n' "$output_dir"
gowall convert --dir "$source_dir" --theme tinty \
    --output "$output_dir" --preview false --yes

# Remove auxiliary directories, preserving gifs when nonempty.
rm -rf -- "$output_dir/ocr" "$output_dir/cluts"
rmdir --ignore-fail-on-non-empty -- "$output_dir/gifs" 2>/dev/null || true

# Refresh through a new image path to bypass Noctalia's texture cache.
bash "$(dirname -- "${BASH_SOURCE[0]}")/noctalia-refresh-wallpaper.sh"
