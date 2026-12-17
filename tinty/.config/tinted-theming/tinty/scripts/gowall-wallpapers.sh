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

# Never let a killed conversion leave half-written images in the visible cache.
# Gowall interprets a dotted directory basename as an output extension.
stage_dir=$(mktemp -d "$HOME/.cache/tinty-wallpapers-stage-XXXXXX")
cleanup() {
    rm -rf -- "$stage_dir" "$output_dir/ocr" "$output_dir/cluts"
    rmdir --ignore-fail-on-non-empty -- "$output_dir/gifs" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

printf 'Tinty: recoloring wallpapers into %s\n' "$output_dir"
gowall convert --dir "$source_dir" --theme tinty \
    --output "$stage_dir" --preview false --yes

# Gowall can create auxiliary directories even with an explicit output path.
rm -rf -- "$stage_dir/ocr" "$stage_dir/cluts"
rmdir --ignore-fail-on-non-empty -- "$stage_dir/gifs" 2>/dev/null || true
while IFS= read -r -d '' file; do
    target="$output_dir/${file#"$stage_dir/"}"
    mkdir -p -- "$(dirname -- "$target")"
    mv -f -- "$file" "$target"
done < <(find "$stage_dir" -type f -print0)
