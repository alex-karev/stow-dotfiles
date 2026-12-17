# Dotfiles

App configs with shared Base16/Base24 colors, configurable UI accents, and
GTK/Qt themes. The commands below use Debian as an example.

![Desktop screenshot](assets/desktop.png)

## Install and activate

Install the apps you want to use, plus these setup tools:

```sh
sudo apt install stow python3 chromium qt5ct qt6ct qt-style-kvantum \
  libglib2.0-bin flatpak nwg-look adwaita-icon-theme
```

Install [Tinty](https://github.com/tinted-theming/tinty#installation).
For wallpaper recoloring, also install [Gowall](https://github.com/Achno/gowall)
and keep original images in `~/Pictures/Wallpapers`.
The desktop configs expect [Noctalia](https://docs.noctalia.dev/).

Clone this repo into `~/Dotfiles`. Back up conflicting configs before stowing;
Stow creates links, not copies. Activate only the packages you need:

```sh
cd ~/Dotfiles
stow tinty
# Optional examples:
stow zsh nvim tmux yazi foot
# For the matching desktop, after installing its dependencies:
stow hyprland noctalia
```

The bundled Zsh config already includes most shell setup, including
`~/.local/bin` on `PATH`. If you use another shell, add this yourself, then
open a new terminal:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

## Neovim

Download the Linux archive for your architecture from the
[official Neovim releases](https://github.com/neovim/neovim/releases/latest).
Extract it and move the extracted directory to `/opt/nvim`, so the executable
is `/opt/nvim/bin/nvim`. Then:

```sh
sudo chmod +x /opt/nvim/bin/nvim
```

Link the executable into `/usr/local/bin`, which is already on `PATH`:

```sh
sudo ln -s /opt/nvim/bin/nvim /usr/local/bin/nvim
```

Check `nvim --version`. The bundled Zsh config already sets Neovim as the editor.

## Tinty and accents

```sh
tinty install
tinty-build
tinty apply base16-default-dark
```

Use **`tinty-build` instead of `tinty build`** to resolve the custom accents.
Edit `~/.config/tinted-theming/tinty/accents.toml`, for example:

```toml
primary = "orange"
secondary = "yellow"
```

Run `tinty-build` followed by `tinty apply "$(tinty current)"` after edits.
Alternatively, run **`tinted-gallery`**: pick a scheme, select accents in the
bottom bar, then press **Build** to rebuild and re-apply. It requires Chromium
and Python 3.11+. Run `tinty install` again after adding or renaming app items.

More details: [Tinty README](tinty/README.md).

## Papirus icons

Install the Papirus icon themes:

```sh
sudo apt install papirus-icon-theme
```

Use **Papirus-Dark** with dark themes, or **Papirus-Light** with light themes.
Select the same icon theme in both GTK and Qt settings for a consistent look.

## GTK

Download the latest [adw-gtk3 release](https://github.com/lassekongo83/adw-gtk3/releases)
and extract both `adw-gtk3` and `adw-gtk3-dark` into `~/.local/share/themes/`.
Open **GTK Settings** (`nwg-look`) from the runner:

1. Under **Widget**, select **adw-gtk3-dark** (or **adw-gtk3** for light mode).
2. Under **Icon theme**, select **Papirus-Dark** (or **Papirus-Light**).
3. Choose your preferred fonts and cursor, then click **Apply**.

Set the dark-mode preference too:

```sh
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
```

Use `prefer-light` for light mode.
Tinty supplies the GTK colors and switches the light/dark theme when applying
schemes. Some libadwaita apps may not honor every color override.

## Qt

After the first Tinty apply:

1. Open `kvantummanager`, select **tinty** under **Change/Delete Theme**, and apply.
2. Open both `qt5ct` and `qt6ct`. Select **kvantum** as the style.
3. Select the custom **tinty** color scheme in each tool.
4. Under **Icon Theme**, select **Papirus-Dark** (or **Papirus-Light**) in both tools,
   then click **Apply**.

Set these in your desktop session environment, then log out and back in:

```sh
QT_QPA_PLATFORMTHEME=qt6ct
QT_STYLE_OVERRIDE=kvantum
```

The Hyprland config already sets `QT_QPA_PLATFORMTHEME`. For Qt5 apps that need
qt5ct integration, launch with `QT_QPA_PLATFORMTHEME=qt5ct` instead.
Restart Qt apps after changing styles. Apps with custom UIs may not follow them.

## Fcitx

Fcitx5 handles multilingual input, especially Chinese Pinyin: type a word's
pronunciation, then select the Chinese characters from the candidate list.
This setup also keeps US English and other keyboard layouts in Fcitx.

Install the input framework, GUI settings, and GTK/Qt integration:

```sh
sudo apt install fcitx5 fcitx5-config-qt fcitx5-chinese-addons \
  fcitx5-frontend-gtk3 fcitx5-frontend-gtk4 \
  fcitx5-frontend-qt5 fcitx5-frontend-qt6
```

The bundled Hyprland config starts Fcitx5 and sets its input-method environment
variables. Log out and back in after installing. On another desktop, add
`fcitx5 -D` to session autostart and configure that desktop's Fcitx integration.

Open **Fcitx 5 Configuration** (`fcitx5-configtool`), or right-click its tray
icon and choose **Configure**. To match this setup:

1. **Input Method:** uncheck **Only Show Current Language** when adding methods.
   In the default group, arrange **Keyboard - English (US)**,
   **Keyboard - any_other_language**, then **Pinyin**. Use the US default layout and Pinyin
   as the default input method.
2. **Global Options:** use **Ctrl+Space** to trigger input, with **Left Shift**
   as the alternate trigger. Keep **Active By Default** off and set
   **Share Input State** to **All**. Set the default page size to **9**.
   Use **Tab / Shift+Tab** for next/previous candidate and **Down / Up** for
   next/previous page. Some options require enabling **Show Advanced Options**.
3. Select **Pinyin** and open its settings. Set page size to **7**, enable
   **Cloud Pinyin**, keep **Prediction** off, and use **Composing pinyin** for
   preedit. Cloud Pinyin uses an online service; disable it for offline input.
4. Under **Addons → Classic User Interface → Configure**, disable
   **Vertical Candidate List** for a horizontal list and enable mouse-wheel
   paging. Use **SimHei 14** for the font, **Sans 10** for menus, and
   **Sans Bold 10** for the tray. SimHei must be installed separately; otherwise
   choose an installed Chinese-capable font. Set Wayland DPI to **92** and
   enable fractional scaling.
5. Apply a Tinty scheme. It selects **tinty** for both UI themes, disables the
   system accent override, and restarts Fcitx5 to refresh the colors.

## Flatpak

Add Flathub if needed:

```sh
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```

### GTK apps

Install the matching GTK themes:

```sh
flatpak install flathub org.gtk.Gtk3theme.adw-gtk3 org.gtk.Gtk3theme.adw-gtk3-dark
```

To also use Tinty's custom colors, grant each app read access to the GTK config.
Replace `APP_ID` with its ID from `flatpak list --app`:

```sh
flatpak override --user --filesystem=xdg-config/gtk-3.0:ro \
  --filesystem=xdg-config/gtk-4.0:ro APP_ID
```

### Qt apps, for example Okular

Check the app's runtime version:

```sh
flatpak list --app --columns=application,runtime
```

Install the matching Kvantum extension. For KDE runtime **6.10**:

```sh
flatpak install flathub org.kde.KStyle.Kvantum//6.10
flatpak override --user --env=QT_STYLE_OVERRIDE=kvantum \
  --filesystem=xdg-config/Kvantum:ro org.kde.okular
```

Repeat the override for other Qt app IDs. Use the extension branch matching
each app's runtime. Fully restart Flatpak apps after setup; they read the
shared theme files, so no copying is needed when Tinty updates colors.
