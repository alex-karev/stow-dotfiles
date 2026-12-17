#!/usr/bin/env python3
"""Update desktop INI appearance keys without rewriting unrelated settings."""

import os
from pathlib import Path
import re
import sys


def update_ini(path: Path, section: str, values: dict[str, str]) -> None:
    text = path.read_text() if path.exists() else ""
    lines = text.splitlines(keepends=True)
    pending = dict(values)
    result = []
    inside = False
    found = False

    def flush() -> None:
        if result and not result[-1].endswith("\n"):
            result[-1] += "\n"
        result.extend(f"{key}={value}\n" for key, value in pending.items())
        pending.clear()

    for line in lines:
        header = re.fullmatch(r"\s*\[([^\]]+)\]\s*", line.strip())
        if header:
            if inside:
                flush()
            inside = header[1] == section
            found |= inside
        if inside:
            key = line.partition("=")[0].strip()
            if "=" in line and key in values:
                result.append(f"{key}={values[key]}\n")
                pending.pop(key, None)
                continue
        result.append(line)
    if not found:
        if result and not result[-1].endswith("\n"):
            result[-1] += "\n"
        result.append(f"[{section}]\n")
    flush()
    updated = "".join(result)
    if updated != text:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(updated)


def main() -> None:
    variant = sys.argv[1]
    if variant not in {"light", "dark"}:
        raise SystemExit("Expected light or dark")
    root = Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")
    theme = "adw-gtk3-dark" if variant == "dark" else "adw-gtk3"
    icons = "Papirus-Tinty-Dark" if variant == "dark" else "Papirus-Tinty-Light"
    for version in (3, 4):
        update_ini(root / f"gtk-{version}.0/settings.ini", "Settings", {
            "gtk-theme-name": theme,
            "gtk-icon-theme-name": icons,
            "gtk-application-prefer-dark-theme": "1" if variant == "dark" else "0",
        })
    for version in (5, 6):
        path = root / f"qt{version}ct/qt{version}ct.conf"
        # Do not create a partial config for an unconfigured Qt platform theme.
        if path.exists():
            update_ini(path, "Appearance", {"icon_theme": icons})


if __name__ == "__main__":
    main()
