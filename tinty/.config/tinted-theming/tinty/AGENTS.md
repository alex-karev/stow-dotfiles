# Tinty agent notes

## Layout and workflow
- This directory is `tinty/.config/tinted-theming/tinty` in the `~/Dotfiles` Stow repo. User config lives at `~/.config/tinted-theming/tinty`.
- `config.toml` defines app items, output paths, and hook order. `templates/config.yaml` registers Mustache templates. `themes/` contains generated outputs; edit templates, not generated files.
- Support both Base16 and Base24. Preserve Base16 fallbacks for Base24-only slots.
- Build with `tinty-build` (`scripts/build.sh`), not plain `tinty build`: it resolves `primary`/`secondary` aliases from `accents.toml`, builds in isolation, then replaces outputs. Defaults without accents.toml: blue/purple.
- Accent values accept color names or `base00`–`base0F`. UI accents must not alter Neovim syntax colors.
- Reapply with `tinty apply "$(tinty current)"`. This runs live desktop hooks, including Fcitx5 restart and wallpaper conversions; avoid full applies for unrelated tests.
- Run `tinty install` after adding/renaming items. This registers local template symlinks, even when reusing another item's themes directory.
- CLI links live in the package's `.local/bin`; restow with `stow --dir="$HOME/Dotfiles" --target="$HOME" --restow tinty`. Shell PATH needs `~/.local/bin`.

## Scripts and integrations
- `tinted-gallery`: executable Python 3.11+ stdlib launcher; starts Tinty gallery and a wrapper on dynamic loopback ports, opens Chromium. Proxies gallery assets under `/gallery/` and routes Apply through detached workers, as well as bottom-control build/reapply. Both use a shared worker lock and survive window closure; logs go to `$XDG_CACHE_HOME` or `~/.cache`. Heartbeats handle Chromium lingering after window closure. Launcher adds `~/.local/bin` to its PATH for Hyprland shortcuts.
- `noctalia-gowall.sh`: recolors only the active wallpaper from its original and reapplies through a checksum-based symlink to bypass texture caching. Its item follows `noctalia` and reuses `themes/gowall`.
- `gowall-wallpapers.sh`: batch recolors `~/Pictures/Wallpapers` into `~/.cache/tinty-wallpapers`, without Noctalia calls. Keep this item late; both wallpaper scripts share a lock, stage outputs before atomic per-file replacement, and clean auxiliary directories on exit (preserve nonempty gifs). Gowall treats dots in output directory basenames as format extensions, so batch staging directory names must not contain dots. Never recolor cached outputs as source images.
- `fcitx5-reload.sh`: selects the generated Classic UI theme, preserves other settings, copies bundled icons, then uses D-Bus Restart. Config reload alone does not refresh theme assets.
- `gtk-themes-reload.sh`: runs as the independent `desktop-appearance` item after `papirus`, before the final `gowall` item. Uses `TINTY_SCHEME_VARIANT` to select `adw-gtk3`/`adw-gtk3-dark`, Papirus-Tinty-Light/Dark, and the GNOME color preference; refreshes GTK icons and touches configured Qtct files. `desktop-settings.py` preserves unrelated GTK/Qt INI settings. The appearance hook must not be chained to icon generation success. `terminal-recolor.sh`: sends generated OSC colors to owned terminal devices.
- `papirus` writes the resolved primary accent to `~/.cache/tinty-papirus/palette.json`. `papirus-icons.py` generates both Papirus-Tinty-Dark and Papirus-Tinty-Light under `$XDG_DATA_HOME/icons` or `~/.local/share/icons`, inheriting installed Papirus-Dark/Light. It recolors blue folder SVGs and preserves aliases, builds icon caches in staging, then publishes both overlays without editing the parent themes.
- Pi theme panel backgrounds use `tinty-mix(#background,#accent,percent)` in `vars`. `scripts/build.sh` resolves these to plain hex before publishing outputs. User/custom messages use blue/violet tints; tool success/error panels use green/red. No Pi runtime changes are needed.
- Kvantum uses paired `.kvconfig`/SVG templates. Unchecked radio/checkbox indicators use primary accent with muted opacity. Keep SVG colors valid; do not append hex digits to resolved color placeholders.
- Flatpak Qt apps need a runtime-matched Kvantum extension, `QT_STYLE_OVERRIDE=kvantum`, and read access to `xdg-config/Kvantum`.
- Blender template/install-hook files may be work in progress; check registration before assuming they are active. Preserve unrelated user changes.

## Checks
Use `bash -n` for shell scripts, Python syntax checks, TOML/XML parsing, and mocked commands for hook tests. Tinty 0.35.0 continues after failed hooks, but missing template directories can abort apply. Missing GUI apps do not prevent template generation.
