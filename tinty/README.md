# Tinty dotfiles

Shared Base16/Base24 themes with configurable UI accents.

## Setup

Install Tinty, then stow this package from `~/Dotfiles`:

```sh
stow tinty
```

Add `~/.local/bin` to your shell's `PATH` so the helper commands are available:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

Register the configured apps, build themes, then apply one:

```sh
tinty install
tinty-build
tinty apply base16-default-dark
```

Run `tinty install` again after adding or renaming an app item.

## UI accents

Edit `~/.config/tinted-theming/tinty/accents.toml`:

```toml
primary = "orange"
secondary = "yellow"
```

Use `red`, `orange`, `yellow`, `green`, `cyan`, `blue`, `purple` (`magenta`),
`brown`, or a palette slot from `base00` to `base0F`. Without this file,
accents default to blue and purple.

**Use `tinty-build`, not `tinty build`.** The helper resolves the custom
accent placeholders before building. After changing accents, rebuild and
re-apply:

```sh
tinty-build
tinty apply "$(tinty current)"
```

Neovim uses these accents for borders without changing syntax colors.

## Gallery

Run `tinted-gallery` to open the Tinty gallery in a Chromium app window.
Requires Chromium and Python 3.11+.

The bottom bar saves accent selections. **Build** rebuilds themes and
re-applies the current theme. Closing the window stops the gallery, but any
build already started continues through re-apply.

## App integration

Noctalia recolors and reapplies the current wallpaper first; Gowall processes
the full collection afterward. Keep original wallpapers in
`~/Pictures/Wallpapers`. Originals remain unchanged.

Fcitx5 restarts automatically to pick up theme changes.
