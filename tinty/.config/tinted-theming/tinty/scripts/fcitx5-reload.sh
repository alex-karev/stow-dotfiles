#!/usr/bin/env bash
set -euo pipefail

# Select the generated Classic UI theme without replacing fonts or input options.
python3 <<'PY'
from pathlib import Path
import os
import re
import shutil

home = Path.home()
config = Path(os.environ.get("XDG_CONFIG_HOME", home / ".config")) / "fcitx5/conf/classicui.conf"
data = Path(os.environ.get("XDG_DATA_HOME", home / ".local/share"))
theme = data / "fcitx5/themes/tinty"
theme.mkdir(parents=True, exist_ok=True)

# Reuse Fcitx's bundled navigation/menu icons, choosing light or dark variants.
variant = "default-dark" if os.environ.get("TINTY_SCHEME_VARIANT") == "dark" else "default"
roots = [data, *(Path(path) for path in os.environ.get("XDG_DATA_DIRS", "/usr/local/share:/usr/share").split(":") if path)]
for name in ("prev.png", "next.png", "radio.png", "arrow.png"):
    for root in roots:
        source = root / "fcitx5/themes" / variant / name
        if source.is_file():
            shutil.copyfile(source, theme / name)
            break
    else:
        raise SystemExit(f"Fcitx5 bundled icon not found: {variant}/{name}")

content = config.read_text() if config.exists() else ""
for key, value in {"Theme": "tinty", "DarkTheme": "tinty", "UseAccentColor": "False"}.items():
    pattern = rf"^{key}=.*$"
    line = f"{key}={value}"
    if re.search(pattern, content, flags=re.MULTILINE):
        content = re.sub(pattern, lambda _: line, content, flags=re.MULTILINE)
    else:
        content = content.rstrip("\n") + "\n" + line + "\n"
config.parent.mkdir(parents=True, exist_ok=True)
config.write_text(content)
PY

if command -v fcitx5-remote >/dev/null 2>&1 && fcitx5-remote --check >/dev/null 2>&1; then
    # ReloadConfig does not refresh cached Classic UI theme assets.
    # Use the controller's Restart action, matching the tray menu.
    if command -v gdbus >/dev/null 2>&1; then
        gdbus call --session \
            --dest org.fcitx.Fcitx5 \
            --object-path /controller \
            --method org.fcitx.Fcitx.Controller1.Restart >/dev/null
    else
        fcitx5 --replace -d >/dev/null 2>&1
    fi
fi
