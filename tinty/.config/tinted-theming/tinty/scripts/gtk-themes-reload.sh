#!/usr/bin/env bash
set -euo pipefail

# Tinty supplies the variant. Never infer it from the previous desktop theme.
case "${TINTY_SCHEME_VARIANT:-}" in
    dark)
        theme=adw-gtk3-dark
        icons=Papirus-Tinty-Dark
        preference=prefer-dark
        opposite=prefer-light
        ;;
    light)
        # adw-gtk3-light does not exist: the unsuffixed theme is light.
        theme=adw-gtk3
        icons=Papirus-Tinty-Light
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
# Force GTK to discard same-name icons after the overlay was regenerated.
gsettings set org.gnome.desktop.interface icon-theme ""
gsettings set org.gnome.desktop.interface icon-theme "$icons"
gsettings set org.gnome.desktop.interface color-scheme "$opposite"
gsettings set org.gnome.desktop.interface color-scheme "$preference"

# Qtct watches these configs; notify it even if the theme name did not change.
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}
for version in 5 6; do
    file="$config_dir/qt${version}ct/qt${version}ct.conf"
    [[ ! -f "$file" ]] || touch -- "$file"
done

# The GTK portal caches user CSS. Refresh only an already-running GTK backend;
# leave the main portal and Hyprland's screencasting backend untouched.
if command -v systemctl >/dev/null 2>&1 && \
    systemctl --user is-active --quiet xdg-desktop-portal-gtk.service; then
    if ! systemctl --user restart xdg-desktop-portal-gtk.service; then
        printf 'GTK appearance: could not restart xdg-desktop-portal-gtk.service\n' >&2
    fi
fi
