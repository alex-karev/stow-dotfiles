#!/usr/bin/env python3
"""Generate small accent-colored folder themes inheriting installed Papirus."""

import fcntl
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

SIZES = (22, 24, 32, 48, 64)


def shade(color: str, factor: float) -> str:
    return "#" + "".join(
        f"{round(int(color[i:i + 2], 16) * factor):02x}" for i in (1, 3, 5)
    )


def main() -> None:
    palette = json.loads(Path(sys.argv[1]).read_text())
    accent = palette["primary"]
    if not isinstance(accent, str) or not re.fullmatch(r"#[0-9a-fA-F]{6}", accent):
        raise ValueError("Papirus primary accent must be a six-digit hex color")
    if palette["variant"] not in {"light", "dark"}:
        raise ValueError("Papirus variant must be light or dark")
    cache_command = shutil.which("gtk-update-icon-cache")
    if not cache_command:
        raise RuntimeError("Missing gtk-update-icon-cache")

    data_home = Path(os.environ.get("XDG_DATA_HOME") or Path.home() / ".local/share")
    icon_root = data_home / "icons"
    search = [icon_root, Path.home() / ".icons"]
    search.extend(Path(p) / "icons" for p in os.environ.get(
        "XDG_DATA_DIRS", "/usr/local/share:/usr/share",
    ).split(":") if p)

    def locate(name: str) -> Path:
        for directory in search:
            if (directory / name / "index.theme").is_file():
                return directory / name
        raise RuntimeError(f"Required icon theme is not installed: {name}")

    source = locate("Papirus")
    for variant in ("Dark", "Light"):
        locate(f"Papirus-{variant}")
    replacements = {
        "#5294e2": accent,
        "#4877b1": shade(accent, .80),
        "#1d344f": shade(accent, .35),
    }
    pattern = re.compile("|".join(replacements), re.IGNORECASE)
    icon_root.mkdir(parents=True, exist_ok=True)
    cache = Path(os.environ.get("XDG_CACHE_HOME") or Path.home() / ".cache")
    cache.mkdir(parents=True, exist_ok=True)
    with (cache / "tinty-papirus.lock").open("w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        with tempfile.TemporaryDirectory(prefix=".papirus-tinty-", dir=icon_root) as temporary:
            stage = Path(temporary)
            # Generate both variants before publishing either. Only their
            # inheritance differs; all folder fills use the current accent.
            for variant in ("Dark", "Light"):
                name = f"Papirus-Tinty-{variant}"
                output = stage / name
                output.mkdir()
                for size in SIZES:
                    directory = source / f"{size}x{size}/places"
                    files = [p for p in directory.iterdir() if any(
                        p.name == prefix + ".svg" or p.name.startswith(prefix + "-")
                        for prefix in ("folder-blue", "user-blue")
                    )]
                    if not files:
                        raise RuntimeError(f"No blue Papirus folder icons in {directory}")
                    destination = output / f"{size}x{size}/places"
                    destination.mkdir(parents=True)
                    for path in files:
                        target = destination / path.name.replace("-blue", "", 1)
                        if path.is_symlink():
                            # Resolve aliases to generated generic names, not
                            # absolute paths back into the source theme.
                            link = os.readlink(path)
                            if "/" in link:
                                raise RuntimeError(f"Unexpected Papirus alias: {path} -> {link}")
                            target.symlink_to(link.replace("-blue", "", 1))
                        else:
                            text = pattern.sub(
                                lambda match: replacements[match[0].lower()], path.read_text(),
                            )
                            target.write_text(text)
                    for target in destination.iterdir():
                        if not target.exists():
                            raise RuntimeError(f"Broken generated icon alias: {target}")
                directories = ",".join(f"{size}x{size}/places" for size in SIZES)
                index = (
                    f"[Icon Theme]\nName={name}\n"
                    f"Comment=Tinty accent-colored Papirus folders ({accent})\n"
                    f"Inherits=Papirus-{variant}\nDirectories={directories}\n"
                )
                for size in SIZES:
                    index += f"\n[{size}x{size}/places]\nSize={size}\nContext=Places\nType=Fixed\n"
                (output / "index.theme").write_text(index)
                subprocess.run([cache_command, "-qf", str(output)], check=True)

            for variant in ("Dark", "Light"):
                name = f"Papirus-Tinty-{variant}"
                target = icon_root / name
                backup = stage / f"old-{name}"
                if target.is_symlink():
                    raise RuntimeError(f"Refusing to replace symlink: {target}")
                if target.exists():
                    target.rename(backup)
                try:
                    (stage / name).rename(target)
                except OSError:
                    if backup.exists():
                        backup.rename(target)
                    raise
    print(f"Papirus: regenerated Papirus-Tinty-Dark and Papirus-Tinty-Light ({accent})")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError, RuntimeError, subprocess.CalledProcessError) as error:
        print(f"Papirus: {error}", file=sys.stderr)
        sys.exit(1)
