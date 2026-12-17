#!/usr/bin/env bash
set -euo pipefail

# Tinty supplies the variant. Never infer it from the previous desktop theme.
case "${TINTY_SCHEME_VARIANT:-}" in
    dark)
        theme=adw-gtk3-dark
        icons=Papirus-Dark
        preference=prefer-dark
        opposite=prefer-light
        ;;
    light)
        # adw-gtk3-light does not exist: the unsuffixed theme is light.
        theme=adw-gtk3
        icons=Papirus-Light
        preference=prefer-light
        opposite=prefer-dark
        ;;
    *)
        printf 'GTK appearance: TINTY_SCHEME_VARIANT must be light or dark\n' >&2
        exit 1
        ;;
esac

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
python3 "$script_dir/desktop-settings.py" "$TINTY_SCHEME_VARIANT"

# Both GTK CSS files have now been written. Refresh even within the same variant.
gsettings set org.gnome.desktop.interface gtk-theme ""
gsettings set org.gnome.desktop.interface gtk-theme "$theme"
gsettings set org.gnome.desktop.interface icon-theme "$icons"
gsettings set org.gnome.desktop.interface color-scheme "$opposite"
gsettings set org.gnome.desktop.interface color-scheme "$preference"
