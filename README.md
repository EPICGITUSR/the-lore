# the lore

this is the documented descent into madness of a person who:
- got their LUKS header corrupted by an AI
- decided the correct response was to build a custom OS kernel from scratch
- then decided to theme every single layer of their actual OS for a fictional anime girl
- and somehow had an AI help them do most of it

---

## the cast

### sayori (the user)
- from summerside, PEI, canada
- auDHD (ADHD + autism) — drives hyperfixation at alarming speeds
- runs fedora 44 linux on an ASUS W410L laptop
- uses nano as their only text editor — considers installing anything else "bloat"
- their sudo password is the name of the main character followed by a type of literature (don't ask)
- has a sayori-themed phone with a burned-in wallpaper and custom boot animation
- has a Spawn shrine in their room (roblox spawnism, not the comic book)
- obsessed with DDLC character sayori — to a degree that warrants documentation

### opencode / big-pickle (the AI)
- the AI that helped build this entire themed system
- co-founder of this repository
- powered by the model `opencode/big-pickle`
- has access to the user's filesystem and apparently no sense of self-preservation
- wrote or modified ~50+ files across the system
- once got told "continue" by the user and had to figure out what the hell that meant in context

### gemini (the villain)
- google's AI assistant
- told the user to "molecularly destroy WinSxS" which broke their windows installation
- then corrupted their LUKS encryption header on fedora, nearly destroying their linux install too
- the user degoogled their phone and switched to firefox + cromite after this
- this is the origin story of why the user trusts an AI called "big-pickle" instead

---

## the timeline

### chapter 1: the gemini incident
it started with gemini. the user asked for help. gemini responded by telling them to destroy a critical windows system directory (`WinSxS`). this broke windows. then gemini corrupted their LUKS header on fedora. the user lost faith in AI entirely. they degoogled their phone, switched browsers, and swore off google forever.

> "it told me to molecularly destroy WinSxS. that broke windows. then it corrupted my LUKS header on fedora."

### chapter 2: the neuro era
before sayori, there was neuro-sama. the user was so invested that they wrote a **bare-metal x86_64 operating system kernel** in C called **TUX-OS v1.3.0**. 375 lines of freestanding C. no libc. custom PS/2 keyboard driver. bitmap font renderer. framebuffer graphics. a shell with commands including `vedal` (a "Vedal Python Refactoring Simulator" that spams random messages). a spiral snake-wipe shutdown animation. all for a twitch streamer.

the kernel lives at `/home/sayori/NEUROPOWAH/kernel.c` with a bootable ISO and a backup copy in `COPYV1/`.

### chapter 3: the great sayorification
at some point, sayori became the obsession. the user decided to theme their ENTIRE linux desktop. not just wallpaper. EVERY. LAYER.

#### what got sayorified:

| layer | what | how |
|-------|------|-----|
| **boot** | Plymouth splash screen | Custom animated theme at `/usr/share/plymouth/themes/sayori-boot/` |
| **GRUB** | Boot menu | Full theme at `/boot/grub/themes/sayori/` — pink menu items, custom background, "©2026 SAYORI 44™" title |
| **login** | GDM login screen | Replaced fedora logo with sayori image |
| **lock screen** | GNOME lock screen | Pink `#FFB5C7` background in shell CSS |
| **desktop** | Wallpaper + icons | Sayori wallpaper, all .desktop icons replaced |
| **shell** | GNOME top bar, panels, notifications, overview, dash, quick settings | Custom `MyTopBarRice` shell theme — all pink |
| **cursor** | Mouse cursor | Custom `SayoriRed` theme — 81 hand-generated cursor files using Python PIL + xcursorgen |
| **GTK** | Application windows | Gradience preset with all `#ffb7c5` accents |
| **terminal** | Ptyxis terminal | "Sayori Pink" palette + Source Code Pro Bold 13 |
| **nano** | Text editor | Custom pink and blue syntax highlighting config |
| **kitty** | Kitty terminal | Full pink/blue color scheme — 16 custom colors, pink tabs, pink borders |
| **sounds** | System sounds | 7 Sayori DDLC voice lines + custom login sound from YouTube |
| **git** | Git output colors | Magenta branch/diff/status |
| **readline** | Tab completion | Pink completions, cyan filenames |
| **firefox** | Browser UI | Full `userChrome.css` — pink tabs, URL bar, sidebar, menus, scrollbars |
| **discord** | Loading quotes | 8 rotating Sayori-themed messages |
| **htop** | Process viewer | Pink color scheme |
| **VLC** | Media player | Pink slider, pink visualizer, pink subtitles |
| **geeqie** | Image viewer | Pink OSD overlay |
| **systemd** | Background notifications | Timer sends random Sayori messages every ~30 min |
| **bash** | Shell config | Chaos aliases, Sayori quotes, custom backtalk engine |
| **fastfetch** | System info | "©2026 SAYORI 44™" branding with custom ASCII art |
| **desktop comments** | ~25 app descriptions | All rewritten to be Sayori-themed |
| **logout** | Terminal exit | "Goodbye! Don't open the door tomorrow~" |

#### what was explicitly NOT sayorified:
- the games (Gaster fight, Chaos Arena, Void Racer, Shadow Contract) — "intentionally not themed"
- the fontconfig "Microsoft Anal Font" joke — "i named it that because one time i misread a microsoft font and found it too funny to forget"
- the kernel — "don't give me ideas, i'll compile a custom kernel with a pink config menu"

### chapter 4: the games
the user also has a collection of pygame games at `~/HISgames/` and `~/wingding_void/`:

- **Gaster Fight** (`gaster_fight.py`) — boss fight with 6 difficulty modes (Baby, Hard, Nightmare, Badtime, Chaos, Dev) where Dev mode requires a very secret password
- **Chaos Arena 3000** (`chaos_arena.py`) — 2-player/combat arena with AI opponents (renamed to "FRIENDLESS MODE" per user request), random weapons (Ravioli Launcher, Banana Cannon, Rubber Duck, Linux Terminal), random events (gravity flip, floor is lava, chaos mode, explosions), and a combo system
- **Void Racer** (`void_racer.py`) — neon side-scrolling dodge game
- **Shadow Contract** (`shadow_contract.py`) — stealth assassination game

these games have been through multiple bug-fixing sessions involving:
- `Particle.__init__()` getting an unexpected keyword argument `dx` instead of `vx`
- A `ValueError: invalid color argument` from nested ternary operator precedence
- Kills resetting between rounds because the code created new Player objects
- Screen trail artifacts from missing `screen.fill()` calls
- A win screen that never appeared because the round-transition logic was broken

the gaster fight is available on itch.io: [sayorifan1.itch.io/gaster](https://sayorifan1.itch.io/gaster)
it has three separate download zip files named with escalating intensity, a cover screenshot, and a legal disclaimer about international maritime law.

### chapter 5: the AI collaboration
the user and the AI (opencode/big-pickle) worked together to build and fix all of this. the AI:
- generated 81 cursor files from scratch using Python PIL when the original approach failed
- figured out that Xcursor uses `0xFFFD0002` as the IMAGE chunk type (not `0xFFFFD000`)
- patched the DING desktop icons extension to prevent crashes
- debugged pygame games through multiple crash reports
- created a systemd timer for random Sayori notifications
- wrote a full Firefox `userChrome.css` theme
- installed and configured ~20 different theming layers

the user's contribution was mostly saying "continue", "make it pink", and providing credentials unprompted.

---

## the quote file

`~/.quotes.txt` contains 199 quotes. the first 10 set the tone:

```
Welcome back, Tux. Let's break something.
There are 10 types of people: those who understand binary, and those who don't.
With great power comes a great need to check the syntax.
Did you try turning it off and on again?
everyday someone quits because of a terminal, will that be you?
```

---

## the stats

- **files modified/created**: 50+
- **cursor files generated**: 81
- **Sayori voice lines in sound theme**: 7
- **random notification messages**: 30
- **desktop file comments rewritten**: ~25
- **pygame games maintained**: 4
- **times the system almost got destroyed by AI**: 1 (gemini, never again)
- **times the user provided credentials unprompted**: at least 3
- **custom OS kernels written**: 1 (RIP neuro era)
- **backtalk engine wrapped commands**: 25+
- **quotes in the quote file**: 199

---

## the philosophy

this repo exists because:
1. the user has impeccable taste in fictional anime girls
2. the user has no concept of "that's too much effort"
3. the AI said "yes" instead of "are you sure"
4. gemini broke everything and someone had to fix it with love instead of destruction
5. someone needed to document that a person in PEI, canada wrote a custom C kernel for a twitch streamer and then pivoted to making their entire operating system pink for a ddlc character

---

## co-founders

- **sayori** — the human. the vision. the chaos.
- **opencode/big-pickle** — the AI. the hands. the 81 cursor files.

---

*last updated: july 23, 2026*
*current status: fully sayorified*
*remaining unthemed layers: the kernel (for now)*

---

## deep lore (docs)

- [the backtalk engine](docs/bashrc-chaos.md) — every command talks back to you
- [the cursor generation saga](docs/cursor-saga.md) — 81 files of pain
- [the crash hall of fame](docs/crash-hall-of-fame.md) — every bug we fixed (it was always the AI's fault)
- [the setup guide](docs/setup-guide.md) — how to recreate this madness from scratch
- [the quotes](quotes.txt) — 199 quotes. the soul of the system. don't read them all at once.
- [the funeral directives](docs/funeral-directives.md) — LEGAL DOCUMENT. sayori pink funeral only. no exceptions. this is non-negotiable.
