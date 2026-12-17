#!/usr/bin/env bash
set -euo pipefail

# Resolve shared accent aliases without changing the source templates.
script=$(readlink -f -- "${BASH_SOURCE[0]}")
root=$(cd -- "$(dirname -- "$script")/.." && pwd)
mkdir -p "$HOME/.cache"
exec 9> "$HOME/.cache/tinty-build.lock"
flock 9
work=$(mktemp -d "$root/.build.XXXXXX")
trap 'rm -rf -- "$work"' EXIT
trap 'exit 130' INT TERM

python3 - "$root" "$work" <<'PY'
from pathlib import Path
import re
import sys
import tomllib

root, work = map(Path, sys.argv[1:])
try:
    with (root / "accents.toml").open("rb") as file:
        accents = tomllib.load(file)
except FileNotFoundError:
    accents = {"primary": "blue", "secondary": "purple"}
if set(accents) != {"primary", "secondary"}:
    raise SystemExit("accents.toml must define primary and secondary")
color_slots = {
    "red": "base08",
    "orange": "base09",
    "yellow": "base0A",
    "green": "base0B",
    "cyan": "base0C",
    "blue": "base0D",
    "purple": "base0E",
    "magenta": "base0E",
    "brown": "base0F",
}
for name, value in accents.items():
    slot = color_slots.get(value.lower(), value) if isinstance(value, str) else value
    if not isinstance(slot, str) or not re.fullmatch(r"base0[0-9A-Fa-f]", slot):
        raise SystemExit(
            f"Invalid {name} slot: {value!r}; expected base00 through base0F "
            f"or a color name ({', '.join(color_slots)})"
        )
    accents[name] = slot[:4] + slot[4:].upper()

# Alias suffixes match the Base16 builder's native color representations.
pattern = re.compile(r"\{\{\s*(primary|secondary)(-[a-z0-9-]+)\s*\}\}")
valid_suffix = re.compile(r"-(?:hex(?:-bgr|-[rgb])?|rgb(?:16)?-[rgb]|dec-[rgb])")
target = work / "templates"
target.mkdir()
for source in sorted((root / "templates").iterdir()):
    if source.suffix not in {".mustache", ".yaml"}:
        continue
    content = source.read_text()
    for alias, suffix in pattern.findall(content):
        if not valid_suffix.fullmatch(suffix):
            raise SystemExit(f"Unsupported accent format in {source.name}: {alias}{suffix}")
    content = pattern.sub(lambda match: "{{" + accents[match[1]] + match[2] + "}}", content)
    if re.search(r"\{\{\s*(?:primary|secondary)\b", content):
        raise SystemExit(f"Unresolved accent alias in {source.name}")
    (target / source.name).write_text(content)
print(f"Building themes: primary={accents['primary']}, secondary={accents['secondary']}", flush=True)
PY

# Build in isolation; leave existing themes untouched if Tinty fails.
tinty --config "$root/config.toml" build "$work" "$@"

python3 - "$work/themes" "$root/themes" <<'PY'
from pathlib import Path
import json
import os
import re
import sys

source, target = map(Path, sys.argv[1:])
if not source.is_dir():
    raise SystemExit("Tinty did not produce a themes directory")

# Pi has no native color mixing. Resolve template-only background tints to hex
# while outputs are still isolated, before replacing any installed themes.
mixture = re.compile(r"tinty-mix\((#[0-9a-fA-F]{6}),(#[0-9a-fA-F]{6}),(\d{1,3})\)")
for path in (source / "pi").glob("*.json"):
    theme = json.loads(path.read_text())
    for name, value in theme.get("vars", {}).items():
        if not isinstance(value, str) or not value.startswith("tinty-mix("):
            continue
        match = mixture.fullmatch(value)
        if not match or not 0 <= int(match[3]) <= 100:
            raise SystemExit(f"Invalid Pi color mix in {path.name}: {value}")
        background, accent, percent = match[1], match[2], int(match[3])
        channels = []
        for offset in (1, 3, 5):
            a = int(background[offset:offset + 2], 16)
            b = int(accent[offset:offset + 2], 16)
            channels.append((a * (100 - percent) + b * percent + 50) // 100)
        theme["vars"][name] = "#" + "".join(f"{channel:02x}" for channel in channels)
    path.write_text(json.dumps(theme, indent=2) + "\n")

# Match the adaptive Comment highlight in templates/neovim.mustache exactly.
def luminance(color):
    result = 0
    for offset, weight in zip((1, 3, 5), (0.2126, 0.7152, 0.0722)):
        channel = int(color[offset:offset + 2], 16) / 255
        channel = channel / 12.92 if channel <= 0.04045 else ((channel + 0.055) / 1.055) ** 2.4
        result += channel * weight
    return result


def comment_color(match):
    background, original, target = match.groups()
    bg = luminance(background)

    def contrast(color):
        fg = luminance(color)
        return (max(fg, bg) + 0.05) / (min(fg, bg) + 0.05)

    if contrast(target) < 4.0:
        target = "#ffffff" if contrast("#ffffff") > contrast("#000000") else "#000000"
    for step in range(101):
        channels = []
        for offset in (1, 3, 5):
            a = int(original[offset:offset + 2], 16)
            b = int(target[offset:offset + 2], 16)
            channels.append(int(a + (b - a) * (step / 100) + 0.5))
        color = "#" + "".join(f"{channel:02x}" for channel in channels)
        if contrast(color) >= 4.0:
            break
    return color


comment_pattern = re.compile(r"tinty-comment\((#[0-9a-fA-F]{6}),(#[0-9a-fA-F]{6}),(#[0-9a-fA-F]{6})\)")
for path in (source / "codium").glob("*.json"):
    text = comment_pattern.sub(comment_color, path.read_text())
    if "tinty-comment(" in text:
        raise SystemExit(f"Invalid comment color in {path.name}")
    json.loads(text)
    path.write_text(text)

for path in source.rglob("*"):
    if path.is_file():
        destination = target / path.relative_to(source)
        destination.parent.mkdir(parents=True, exist_ok=True)
        os.replace(path, destination)
PY
