# the cursor generation saga

## the problem

the user wanted a custom mouse cursor that was red and Sayori-themed. sounds simple right? it was not.

## attempt 1: the wrong format

we generated cursor files using Python PIL, thinking we were making valid Xcursor files. they were not. the cursor was invisible, broken, or showed garbage.

the issue: we were using the wrong chunk type.

## the discovery

Xcursor files use a specific binary format. the modern IMAGE chunk type is `0xFFFD0002`, NOT `0xFFFFD000`.

this took an embarrassing amount of debugging to figure out.

## the solution

we ended up generating 81 individual PNG cursor images using Python PIL, then converting them to proper Xcursor format using `xcursorgen`.

### the process:
1. generate PNG images for each cursor state (normal select, text select, resize variants, wait, etc.)
2. write xcursorgen config files mapping hotspots
3. run xcursorgen to produce valid Xcursor binary files
4. create symlinks for aliases (e.g., `left_ptr` → `default`)
5. write an `index.theme` with proper `[Cursor Theme]` section
6. install to `~/.icons/SayoriRed/`

### the 81 cursor files:
each one represents a different cursor state — pointer, text select, crosshair, wait, hand, move, resize in all directions, unavailable, etc. plus symlinks for compatibility aliases.

## the index.theme trap

the `index.theme` file had to have the correct section header. initially it was missing the `[Cursor Theme]` section entirely, which meant GNOME wouldn't recognize it as a valid cursor theme.

the fixed version:
```ini
[Icon Theme]
Name=SayoriRed
Comment=Sayori-themed red cursor
Inherits=redstock

[Cursor Theme]
Name=SayoriRed
```

## the application

applying a cursor theme on GNOME requires changes in THREE places:
1. `dconf` setting `org.gnome.desktop.interface cursor-theme`
2. `dconf` setting `org.gnome.desktop.wm.preferences cursor-theme`
3. `gsettings` for both
4. the `~/.profile` environment variables (`XCURSOR_THEME` and `XCURSOR_SIZE`)

all of these had to be set, AND the user had to log out and back in for it to take effect.

## the files

```
~/.icons/SayoriRed/
├── index.theme
├── cursors/
│   ├── default
│   ├── left_ptr
│   ├── text
│   ├── crosshair
│   ├── hand1
│   ├── hand2
│   ├── ... (81 files total)
│   └── (many symlinks)
```

## lesson learned

Xcursor format is `0xFFFD0002`. not `0xFFFFD000`. write it down.
