# the backtalk engine

the `.bashrc` on this system is not a configuration file. it is a sentient antagonist.

every single command you type gets intercepted by a wrapper function that prints a dramatic sci-fi/anime description before executing the real command. the system talks back to you. constantly. about everything.

## how it works

a function called `print_backtalk` picks a random line from `~/.quotes.txt` and prints it alongside a dramatic prefix. every command is wrapped:

```bash
ls() {
    print_backtalk "\e[1;31m[INDEXING REGISTRY]\e[0m"
    command ls --color=auto "$@"
}
```

that's right. listing files triggers `[INDEXING REGISTRY]` followed by a random creepy/funny quote.

## the command roster

| Command | What it says | Vibe |
|---------|-------------|------|
| `ls` | `[INDEXING REGISTRY]` | cataloguing |
| `cd` | `[SHADOW TRAVERSAL]` | mysterious |
| `cat` | `[DECRYPTING DATA STREAMS]` | hacker |
| `rm` | `[PERMANENT MOLECULAR DISINTEGRATION]` | dramatic |
| `cp` | `[REPLICATING DNA STRANDS]` | sci-fi |
| `mv` | `[TELEPORTING MATRICES]` | sci-fi |
| `grep` | `[SIFTING THROUGH DATA ASHES]` | edgy |
| `nano` | `[ALTERING THE SACRED TEXTS]` | reverent |
| `vim` | `[ENTERING THE LABYRINTH OF NO ESCAPE]` | accurate |
| `clear` | `[BURNING THE EVIDENCE AND WIPING THE FLOOR]` | suspicious |
| `ssh` | `[ESTABLISHING QUANTUM WORMHOLE TO DISTANT HOST]` | dramatic |
| `chmod` | `[RE-ESTABLISHING THE CASTE SYSTEM PERMISSIONS]` | political |
| `ps` | `[EXPOSING PARASITIC BACKGROUND ENTITIES AND SPECTRAL PROCESS NODES]` | terrifying |
| `wget` | `[ESTABLISHING ILLEGAL UPLINK: STREAMING REMOTE ARCHIVES INTO PROTECTED MEMORY]` | criminal |
| `whoami` | `[QUERYING EXISTENTIAL RECORDS]` + "(For now...)" | existential |
| `uptime` | `[COUNTING THE MILLISECONDS UNTIL BIOLOGICAL LIFE EXPIRES]` | mortality |
| `exit` | `[CONTAINMENT PROTOCOL: SESSION LOCKED]` + "Severing consciousness link..." | dramatic |

### dnf (package manager) has context-aware messages

| Action | What it says |
|--------|-------------|
| `dnf install` | `[DEPLOYING FOREIGN BIOLOGICAL BINARY VECTOR INTO ACTIVE FILING CLUSTERS]` |
| `dnf remove` | `[INCINERATING REPLICANT CORE SYSTEM LOGIC STRAND]` |
| `dnf update` | `[MUTATING UNDERLYING ENVIRONMENT STRATA — STANDBY FOR LOGICAL SHIFT]` |
| `dnf` (default) | `[RECALIBRATING CORE INFRASTRUCTURE MATRICES]` |

### adb (android debug bridge) is also context-aware

| Action | What it says |
|--------|-------------|
| `adb shell` | `[HIJACKING DEVICE KERNEL SHELL]` |
| `adb devices` | `[SCANNING FOR COUNTERFEIT HARDWARE NODES]` |
| `adb push/pull` | `[EXFILTRATING REPLICANT CELLULAR MEMORY]` |
| `adb reboot` | `[FORCING DEVICE INTO UNRECOVERABLE COMA]` |

### git is a criminal enterprise

| Action | What it says |
|--------|-------------|
| `git init` | `[SPAWNING BLACK-MARKET SECURE CRYPT]` |
| `git add` | `[STAGING STOLEN INTEL FOR TRANSMISSION]` |
| `git commit` | `[SEALING COMPROMISED DATA IN HARDENED ENVELOPE]` |
| `git push` | `[EXFILTRATING GOVERNMENT LOGS TO OFFSHORE RELAY SERVER]` |
| `git pull/clone` | `[INTERCEPTING SECURE SATELLITE BROADCAST DOWNLINK]` |

### sudo is a special case

```
[ELEVATING TO PRIVILEGE BECAUSE YOU WANT TO BE A KING BUT YOU AINT]
» "It is unsafe to leave me alone."

(if it fails)
[AUTHENTICATION FAILURE DETECTED]
[BREACH REPORT] Intended local target logged at IP: <your actual local IP>
```

### the command not found handler

if you type something that doesn't exist:

```
[ERROR]: 'whatever' is not found.
You are on Fedora, you fking clown.
Initiating counter-measures for unauthorized behavior...

[COMMAND FAILED]
LOGGING FAILURE TO SERVER...
TARGET IP: 192.168.5.21 (LOCATING...)
DOX FILE CREATED FOR: <your username>
```

it threatens to dox you. for a typo.

### the other special features

- **startup meme audio**: plays `bottom3.mp3` at 80% volume on terminal open
- **big text crash out**: prints `WE GON' CRASH OUT LIKE THE FUCKIN' STOCK MARKET` in giant terminal text
- **jujutsu kaisen domain clash**: `domainclash` opens two terminals, one with blue cmatrix, one with red cmatrix, then randomly kills one after a random delay
- **root escalation monitor**: if you're root or sudo, prints `"oh my god is bro gonna bootloop himself again? for the 40th time?"`

## the aliases

```
assassination2 → shadow_contract.py
voidracer      → void_racer.py
chaos          → chaos_arena.py
gaster         → gaster_fight.py (with music)
purge          → shadow_assassin.py (with music)
purist         → DDLC Purist mod in gamescope
relapse        → DDLC Relapse mod in gamescope
snafu          → DDLC SNAFU mod in gamescope
spiders        → spider verification test (with music)
jump           → platformer nightmare
SAYORI         → force-replaces all .desktop icons with sayori
```

## the quote file

the quotes file has 199 entries. they range from:
- creepy system messages ("I remember everything you deleted")
- anime quotes (Jujutsu Kaisen domain expansion names in japanese)
- DDLC references ("i gently open the door")
- Monika being jealous ("I noticed you have an image file named sayori.jpg. It would be a shame if something... unlinked it")
- self-aware system threats ("Your swap partition sent a suicide note")
- the "GET OUT OF MY HEAD" copypasta repeated 35 times

this is not a bashrc. this is a lifestyle.
