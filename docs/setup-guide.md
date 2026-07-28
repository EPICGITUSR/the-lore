# setup guide

how to recreate the Sayorified system from scratch. or how to understand the depth of the madness.

## prerequisites

- fedora linux (tested on fedora 44)
- GNOME desktop environment
- an unhealthy obsession with a fictional anime girl
- an AI with no sense of self-preservation
- your sudo password ready (don't type it in any README files)

## layer 1: plymouth boot theme

the boot splash screen when the system starts.

```
/usr/share/plymouth/themes/sayori-boot/
```

custom plymouth theme with sayori images. requires `plymouth-theme-*` package and `sudo plymouth-set-default-theme sayori-boot`.

## layer 2: GRUB theme

the boot menu before the OS loads.

```
/boot/grub/themes/sayori/
├── background.png     (1920x1080 sayori on dark purple gradient)
├── theme.txt          (menu layout, pink #ffb7c5 selected items)
├── terminus.pf2       (DroidSansBold)
└── terminus_bold.pf2  (DroidSansRegular)
```

applied via `/etc/default/grub`:
```
GRUB_THEME="/boot/grub/themes/sayori/theme.txt"
GRUB_TERMINAL_OUTPUT="gfxterm"
GRUB_GFXMODE=1920x1080
```

regenerate with: `sudo grub2-mkconfig -o /boot/grub2/grub.cfg`

## layer 3: GDM login screen

replace the fedora logo:
```
sudo cp ~/Pictures/sayori_fixed.png /usr/share/pixmaps/fedora-gdm-logo.png
```

## layer 4: GNOME shell theme

```
~/.themes/MyTopBarRice/gnome-shell/gnome-shell.css
```

apply with `gsettings set org.gnome.shell.extensions.user-theme name 'MyTopBarRice'`

requires the `user-theme@gnome-shell-extensions.gcampax.github.com` extension.

## layer 5: cursor theme

```
~/.icons/SayoriRed/
├── index.theme
└── cursors/ (81 files + symlinks)
```

generated using Python PIL for PNGs + xcursorgen for Xcursor conversion. see `docs/cursor-saga.md` for the full story.

apply with:
```bash
gsettings set org.gnome.desktop.interface cursor-theme 'SayoriRed'
gsettings set org.gnome.desktop.wm.preferences cursor-theme 'SayoriRed'
```

## layer 6: GTK theme

use Gradience to create a preset at:
```
~/.var/app/com.github.GradienceTeam.Gradience/config/presets/user/sayo-preset.json
```

all accent colors set to `#ffb7c5`.

## layer 7: terminal (Ptyxis)

custom palette at:
```
~/.local/share/org.gnome.Ptyxis/palettes/sayori.palette
```

font: Source Code Pro Bold 13 (set in dconf and Ptyxis profile).

## layer 8: nano

```
~/.nanorc
```

pink and blue syntax highlighting. keywords cyan, strings pink, comments dim blue.

## layer 9: kitty

```
~/.config/kitty/kitty.conf
```

full pink/blue color scheme with 16 custom terminal colors, pink tabs, pink borders, pink selection.

## layer 10: firefox

```
~/.config/mozilla/firefox/<profile>/chrome/userChrome.css
```

pink tabs, URL bar, sidebar, menus, scrollbars. requires `toolkit.legacyUserProfileCustomizations.stylesheets` set to `true` in `about:config`.

## layer 11: git

```
~/.gitconfig
```

pink branch/diff/status via `[color "diff"]`, `[color "branch"]`, etc. subsections.

## layer 12: readline

```
~/.inputrc
```

pink tab completions, cyan filenames.

## layer 13: sounds

```
~/.local/share/sounds/__custom/
├── *.oga          (7 Sayori DDLC voice lines)
└── login-sound.oga (YouTube clip, 22-29s)
```

applied via dconf: `org.gnome.desktop.sound theme-name '__custom'`

login sound via autostart:
```
~/.config/autostart/sayori-login-sound.desktop
```

## layer 14: systemd notifications

```
~/.config/sayori-notify.sh
~/.config/systemd/user/sayori-notify.service
~/.config/systemd/user/sayori-notify.timer
```

sends random Sayori messages via `notify-send` every ~30 minutes.

## layer 15: htop

```
~/.config/htop/htoprc
```

custom pink color scheme.

## layer 16: VLC

```
~/.config/vlc/vlcrc
```

pink slider, pink visualizer ball, pink subtitles.

## layer 17: geeqie

```
~/.config/geeqie/geeqierc.xml
```

pink OSD overlay background (255, 183, 197) with white text.

## layer 18: discord

```
~/.config/discord/quotes.json
```

8 rotating Sayori-themed loading messages.

## layer 19: bashrc

```
~/.bashrc
```

the backtalk engine. 25+ wrapped commands. context-aware messages for dnf, adb, git, curl. startup audio. big text crash out. domain clash. see `docs/bashrc-chaos.md`.

## layer 20: fastfetch

```
~/.config/fastfetch/config.jsonc
~/.config/fastfetch/sayori.txt
```

"©2026 SAYORI 44™" branding with custom ASCII art.

## layer 21: desktop comments

~25 `.desktop` files in `~/.local/share/applications/` with Sayorified Comment fields.

## layer 22: logout

```
~/.bash_logout
```

"Goodbye! Don't open the door tomorrow~"

## layer 23: quotes

```
~/.quotes.txt
```

199 quotes. the soul of the backtalk engine. don't read them all at once.

## verification

after all this, your system should:
- boot with a sayori splash screen
- show a sayori GRUB menu
- display a sayori login screen
- have pink panels, cursors, and windows
- play a sound when you log in
- play a sound when you open a terminal
- have every command talk back to you
- send you random notifications
- say goodbye when you close a terminal
- make you question your life choices

if all of this is working, congratulations. you are fully sayorified.
