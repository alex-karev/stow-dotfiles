#!/usr/bin/env bash
set -euo pipefail

# Recolor and reapply only the active wallpaper before the later batch hook.
source_dir="$HOME/Pictures/Wallpapers"
output_dir="$HOME/.cache/tinty-wallpapers"
command -v noctalia >/dev/null 2>&1 || exit 0
if ! wallpaper=$(noctalia msg wallpaper-get) || [[ -z "$wallpaper" ]]; then
    printf 'Tinty: could not read the current Noctalia wallpaper\n' >&2
    exit 1
fi

# Resolve refresh links and always recolor the original, not a recolored image.
wallpaper=$(readlink -f -- "$wallpaper") || exit 0
case "$wallpaper" in
    "$output_dir/"*) original="$source_dir/${wallpaper#"$output_dir/"}" ;;
    "$source_dir/"*)
        original="$wallpaper"
        wallpaper="$output_dir/${wallpaper#"$source_dir/"}"
        ;;
    *) exit 0 ;;
esac
if [[ ! -f "$original" ]]; then
    printf 'Tinty: original wallpaper does not exist: %s\n' "$original" >&2
    exit 1
fi
if ! command -v gowall >/dev/null 2>&1; then
    printf 'Tinty: gowall is not installed or not on PATH\n' >&2
    exit 1
fi

# Share the batch hook's lock so manual runs cannot overwrite this conversion.
mkdir -p "$(dirname -- "$wallpaper")"
exec 9> "$HOME/.cache/tinty-wallpapers.lock"
flock 9
stage_dir=$(mktemp -d "$HOME/.cache/.tinty-wallpaper-current.XXXXXX")
cleanup() {
    rm -rf -- "$stage_dir" "$output_dir/ocr" "$output_dir/cluts"
    rmdir --ignore-fail-on-non-empty -- "$output_dir/gifs" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
staged="$stage_dir/${wallpaper##*/}"
gowall convert "$original" --theme tinty \
    --output "$staged" --preview false --yes
mv -f -- "$staged" "$wallpaper"

# A new path bypasses Noctalia's unchanged-path check and texture cache.
checksum=$(sha256sum < "$wallpaper")
checksum="${checksum%% *}"
refresh_dir="$HOME/.cache/tinty-wallpaper-current/$checksum"
refresh_path="$refresh_dir/${wallpaper##*/}"
mkdir -p "$refresh_dir"
ln -sfn -- "$wallpaper" "$refresh_path"
noctalia msg wallpaper-set "$refresh_path"
