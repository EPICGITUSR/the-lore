# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

alias update-icons='find /usr/share/applications/ /var/lib/flatpak/exports/share/applications/ ~/.local/share/applications/ -name "*.desktop" 2>/dev/null | while read -r file; do
    icon_name=$(grep -E "^Icon=" "$file" | head -n 1 | sed "s/^Icon=//g" | tr -d "[:space:]")
    if [ -n "$icon_name" ] && [[ "$icon_name" != /* ]]; then
        cp ~/.local/share/icons/hicolor/48x48/apps/firefox.png ~/.local/share/icons/hicolor/48x48/apps/"$icon_name".png 2>/dev/null
    fi
done; gtk-update-icon-cache -f ~/.local/share/icons/hicolor/'

# Custom Thukuna Overlord Re-sync
alias SAYORI='sudo find /usr/share/applications/ /var/lib/flatpak/exports/share/applications/ ~/.local/share/applications/ -type f -name "*.desktop" 2>/dev/null | while read -r file; do sudo sed -i "s|^Icon=.*|Icon=/home/sayori/Pictures/sayori_fixed.png|g" "$file" 2>/dev/null; done && rm -rf ~/.cache/gnome-shell/icon-cache/* ~/.cache/thumbnails/* 2>/dev/null && xdg-desktop-menu forceupdate'

alias SAYORI!="sed -i 's|^Icon=.*|Icon=/home/sayori/Pictures/sayori_fixed.png|g' ~/.local/share/applications/*.desktop ~/Desktop/*.desktop 2>/dev/null; gtk-update-icon-cache -f ~/.local/share/icons/ 2>/dev/null; update-desktop-database ~/.local/share/applications/ 2>/dev/null"


# Custom Long Distance Phone Connection Loop
remote2024() {
    local phone_ip="100.116.134.3"
    echo "Connecting over Tailscale to Moto G Play 2024 ($phone_ip)..."
    if adb connect "$phone_ip:5555" | grep -Ei "connected"; then
        scrcpy --turn-screen-off --power-off-on-close
    else
        echo "❌ Connection failed! Make sure Tailscale is active on both devices."
    fi
}
alias REMOTE2024="remote2024"
alias Remote2024="remote2024"

# Custom quotes display on startup
[[ -f ~/.quotes.txt ]] && echo -e "$(shuf -n 1 ~/.quotes.txt)"

# Typo Engine Handle
command_not_found_handle() {
    echo -e "\e[31m[ERROR]: '$1' is not found.\e[0m"
    echo "You are on Fedora, you fking clown."
    echo "Initiating counter-measures for unauthorized behavior..."
    echo ""
    echo "[COMMAND FAILED]"
    echo "LOGGING FAILURE TO SERVER..."
    echo "TARGET IP: 192.168.5.21 (LOCATING...)"
    echo "DOX FILE CREATED FOR: $(whoami)"
    return 127
}

# ==============================================================================
# FAST INSTANT BACKTALK ENGINE (Quotes Shuffle, No Delays)
# ==============================================================================
print_backtalk() {
    local prefix="$1"
    local raw_quote=$(shuf -n 1 ~/.quotes.txt 2>/dev/null || echo "No quotes available.")
    local formatted_quote=$(printf "%b" "${raw_quote//\\e/\\033}")
    printf "%b\n" "${prefix}" >&2
    printf "\e[1m»\e[0m %b\n\n" "${formatted_quote}" >&2
}

# Overriden System Core Commands
unalias ls 2>/dev/null
ls() {
    print_backtalk "\e[1;31m[INDEXING REGISTRY]\e[0m"
    command ls --color=auto "$@"
}

cd() {
    print_backtalk "\e[1;33m[SHADOW TRAVERSAL]\e[0m"
    command cd "$@"
}

pwd() {
    print_backtalk "\e[1;32m[COORDINATE TRACE]\e[0m"
    command pwd "$@"
}

cat() {
    print_backtalk "\e[1;35m[DECRYPTING DATA STREAMS]\e[0m"
    command cat "$@"
}

help() {
    print_backtalk "\e[1;31m[DENIED: RECOVERY PROTOCOLS LOCKED]\e[0m"
    command help "$@"
}

exit() {
    print_backtalk "\e[1;31m[CONTAINMENT PROTOCOL: SESSION LOCKED]\e[0m"
    printf "\e[1;31mOverride accepted. Severing consciousness link...\e[0m\n"
    builtin exit
}

ping() {
    print_backtalk "\e[1;33m[BROADCASTING LOCALIZATION BEACON]\e[0m"
    command ping "$@"
}

mkdir() {
    print_backtalk "\e[1;34m[FABRICATING NEW SECTOR ARCHIVE]\e[0m"
    command mkdir "$@"
}

rm() {
    print_backtalk "\e[1;31m[PERMANENT MOLECULAR DISINTEGRATION]\e[0m"
    command rm "$@"
}

cp() {
    print_backtalk "\e[1;36m[REPLICATING DNA STRANDS]\e[0m"
    command cp "$@"
}

mv() {
    print_backtalk "\e[1;33m[TELEPORTING MATRICES]\e[0m"
    command mv "$@"
}

function grep {
    print_backtalk "\e[1;35m[SIFTING THROUGH DATA ASHES]\e[0m"
    command grep --color=auto "$@"
}

nano() {
    print_backtalk "\e[1;32m[ALTERING THE SACRED TEXTS]\e[0m"
    command nano "$@"
}

vim() {
    print_backtalk "\e[1;32m[ENTERING THE LABYRINTH OF NO ESCAPE]\e[0m"
    command vim "$@"
}

clear() {
    command clear
    print_backtalk "\e[1;30m[BURNING THE EVIDENCE AND WIPING THE FLOOR]\e[0m"
}

ssh() {
    print_backtalk "\e[1;35m[ESTABLISHING QUANTUM WORMHOLE TO DISTANT HOST]\e[0m"
    command ssh "$@"
}

chmod() {
    print_backtalk "\e[1;31m[RE-ESTABLISHING THE CASTE SYSTEM PERMISSIONS]\e[0m"
    command chmod "$@"
}

chown() {
    print_backtalk "\e[1;31m[FORCIBLY CHANGING REPLICANT OWNERSHIP]\e[0m"
    command chown "$@"
}

df() {
    print_backtalk "\e[1;33m[MEASURING COGNITIVE STORAGE CAPACITY]\e[0m"
    command df "$@"
}

free() {
    print_backtalk "\e[1;32m[PROBING SHORT-TERM SANITY LEVELS]\e[0m"
    command free "$@"
}

ps() {
    print_backtalk "\e[1;30m[EXPOSING PARASITIC BACKGROUND ENTITIES AND SPECTRAL PROCESS NODES]\e[0m"
    command ps "$@"
}

wget() {
    print_backtalk "\e[1;31m[ESTABLISHING ILLEGAL UPLINK: STREAMING REMOTE ARCHIVES INTO PROTECTED MEMORY]\e[0m"
    command wget "$@"
}

uname() {
    print_backtalk "\e[1;35m[DECONSTRUCTING HOST MATRIX LOGIC STRATAGEMS]\e[0m"
    command uname "$@"
}

uptime() {
    local live_time=$(command uptime -p | sed 's/up //')
    print_backtalk "\e[1;31m[COUNTING THE MILLISECONDS UNTIL BIOLOGICAL LIFE EXPIRES: ${live_time}]\e[0m"
    command uptime "$@"
}

whoami() {
    print_backtalk "\e[1;33m[QUERYING EXISTENTIAL RECORDS: USER ENTITY CONSCIOUSNESS SHIFTING]\e[0m"
    command whoami "$@"
    printf "\e[1;30m(For now...)\e[0m\n\n"
}

history() {
    print_backtalk "\e[1;31m[RETRIEVING MEMORY FILES: ACCESSING THE RECORD OF YOUR SINNING PATHS]\e[0m"
    command history "$@"
}

dnf() {
    local action="$1"
    local tag="\e[1;36m[RECALIBRATING CORE INFRASTRUCTURE MATRICES]\e[0m"
    if [[ "${action}" == "install" ]]; then
        tag="\e[1;31m[DEPLOYING FOREIGN BIOLOGICAL BINARY VECTOR INTO ACTIVE FILING CLUSTERS]\e[0m"
    elif [[ "${action}" == "remove" || "${action}" == "erase" ]]; then
        tag="\e[1;31m[INCINERATING REPLICANT CORE SYSTEM LOGIC STRAND]\e[0m"
    elif [[ "${action}" == "update" || "${action}" == "upgrade" ]]; then
        tag="\e[1;32m[MUTATING UNDERLYING ENVIRONMENT STRATA — STANDBY FOR LOGICAL SHIFT]\e[0m"
    fi
    print_backtalk "${tag}"
    command dnf "$@"
}

kill() {
    print_backtalk "\e[1;31m[TERMINATING TARGET PROCESS: EXECUTING CONSCIOUSNESS PURGE PROTOCOL]\e[0m"
    command kill "$@"
}

sudo() {
    local prefix="\e[1;31m[ELEVATING TO PRIVILEGE BECAUSE YOU WANT TO BE A KING BUT YOU AINT]\e[0m"
    local quote='It is unsafe to leave me alone.'
    printf "%b\n" "${prefix}" >&2
    printf "\e[1m» \"%s\"\e[0m\n\n" "${quote}" >&2
    
    command sudo "$@"
    local sudo_status=$?
    if [ $sudo_status -ne 0 ]; then
        printf "\n\e[1;31m[AUTHENTICATION FAILURE DETECTED]\e[0m\n" >&2
        local my_ip=$(ip route get 1.1.1.1 2>/dev/null | awk '{print $7}')
        [ -z "$my_ip" ] && my_ip=$(hostname -i 2>/dev/null | awk '{print $1}')
        printf "\e[1;31m[BREACH REPORT] Intended local target logged at IP: \e[1;33m%s\e[0m\n\n" "${my_ip:-unknown}" >&2
    fi
    return $sudo_status
}

adb() {
    local sub_cmd="$1"
    local tag="\e[1;36m[INTERCEPTING MOBILE TRANSLATIONS]\e[0m"
    case "${sub_cmd}" in
        "shell") tag="\e[1;35m[HIJACKING DEVICE KERNEL SHELL]\e[0m" ;;
        "devices") tag="\e[1;32m[SCANNING FOR COUNTERFEIT HARDWARE NODES]\e[0m" ;;
        "push"|"pull") tag="\e[1;33m[EXFILTRATING REPLICANT CELLULAR MEMORY]\e[0m" ;;
        "install"|"uninstall") tag="\e[1;31m[FORCING MALICIOUS PAYLOAD INJECTION]\e[0m" ;;
        "reboot") tag="\e[1;31m[FORCING DEVICE INTO UNRECOVERABLE COMA]\e[0m" ;;
        "logcat") tag="\e[1;34m[HARVESTING TELEMETRY STREAMS AND FORENSICS]\e[0m" ;;
    esac
    print_backtalk "${tag}"
    command adb "$@"
}

fastboot() {
    local sub_cmd="$1"
    local tag="\e[1;31m[WARNING: TAMPER FLAG TRIPPED - WARRANTY NULLIFIED]\e[0m"
    case "${sub_cmd}" in
        "devices") tag="\e[1;33m[PROBING BRICKED HARDWARE SILICON]\e[0m" ;;
        "flash") tag="\e[1;31m[CRITICAL: WRITING TO BAD MEMORY SECTORS - BLOCKS FAILING]\e[0m" ;;
        "erase") tag="\e[1;31m[FATAL: PARTITION TABLE CORRUPTED DURING WIPING PROCESS]\e[0m" ;;
        "boot") tag="\e[1;31m[HARDWARE ALERT: SIGNATURE VERIFICATION FAILURE - BOOTLOOP IMMINENT]\e[0m" ;;
        "oem"|"flashing")
            if [[ "$2" == *"lock"* || "$2" == *"unlock"* ]]; then
                tag="\e[1;31m[SECURITY VOID: MAINBOARD FUSE BLOWN PERMANENTLY]\e[0m"
            else
                tag="\e[1;35m[HIJACKING LOW-LEVEL OEM REGISTERS]\e[0m"
            fi
            ;;
        "reboot") tag="\e[1;33m[SYSTEM STATE: ATTEMPTING POST-MORTEM HARDWARE RESUSCITATION]\e[0m" ;;
    esac
    print_backtalk "${tag}"
    command fastboot "$@"
}

git() {
    local sub_cmd="$1"
    local tag="\e[1;36m[COMPILING CRYPTOGRAPHIC SNAPSHOTS]\e[0m"
    case "${sub_cmd}" in
        "init") tag="\e[1;32m[SPAWNING BLACK-MARKET SECURE CRYPT]\e[0m" ;;
        "add") tag="\e[1;33m[STAGING STOLEN INTEL FOR TRANSMISSION]\e[0m" ;;
        "commit") tag="\e[1;35m[SEALING COMPROMISED DATA IN HARDENED ENVELOPE]\e[0m" ;;
        "push") tag="\e[1;31m[EXFILTRATING GOVERNMENT LOGS TO OFFSHORE RELAY SERVER]\e[0m" ;;
        "pull"|"clone") tag="\e[1;34m[INTERCEPTING SECURE SATELLITE BROADCAST DOWNLINK]\e[0m" ;;
        "status") tag="\e[1;30m[DIAGNOSING OPERATIONAL FOOTPRINT AND LEAK COVERAGE]\e[0m" ;;
    esac
    print_backtalk "${tag}"
    command git "$@"
}

curl() {
    local first_arg="$1"
    local tag="\e[1;33m[TUNNELING ENCRYPTED SATELLITE DOWNLINK]\e[0m"
    if [[ "$*" == *"-O"* || "$*" == *"-o"* ]]; then
        tag="\e[1;31m[MALWARE VECTORS ACQUIRED: STREAMING BINARY DIRECTLY TO DISK CLUSTER]\e[0m"
    elif [[ "$*" == *"-X POST"* || "$*" == *"-d"* ]]; then
        tag="\e[1;31m[EXFILTRATION IN PROGRESS: INJECTING LOCAL ENVIROMENT VARIABLES TO REMOTE ENDPOINT]\e[0m"
    elif [[ "${first_arg}" == *"http"* ]]; then
        tag="\e[1;35m[ESTABLISHING UNAUTHORIZED BACKDOOR RELAY TO: ${first_arg}]\e[0m"
    fi
    print_backtalk "${tag}"
    command curl "$@"
}

# Root Exploit Monitor
if [ "$EUID" -eq 0 ] || [[ "$(ps -o comm= $PPID 2>/dev/null)" == *"sudo"* ]]; then
    printf "\n\e[1;31m[ROOT ESCALATION INTERCEPTED]\e[0m\n" >&2
    printf "\e[1;33m» \"oh my god is bro gonna bootloop himself again? for the 40th time?\"\e[0m\n\n" >&2
fi

# Jujutsu Kaisen Domain Clash Script
domain_clash() {
    ptyxis --new-window --maximize -- bash -c 'echo -e "\e[1;34m[JUNTEN: AO] INITIALIZING BLUE DOMAIN CLASH...\e[0m"; sleep 0.8; cmatrix -C blue -b' &
    sleep 0.3
    ptyxis --new-window --maximize -- bash -c 'echo -e "\e[1;31m[HANTEN: AKA] INITIALIZING RED DOMAIN CLASH...\e[0m"; sleep 0.8; cmatrix -C red -b' &
    local struggle_time=$((RANDOM % 5 + 4))
    sleep ${struggle_time}
    local target_pids=($(pgrep -f "cmatrix -C"))
    if [ ${#target_pids[@]} -gt 0 ]; then
        local loser_index=$((RANDOM % ${#target_pids[@]}))
        kill -9 "${target_pids[$loser_index]}" 2>/dev/null
    fi
}
alias domainclash="domain_clash"

# opencode
export PATH=/home/sayori/.opencode/bin:$PATH


export HOME="/home/sayori"
export USER="sayori"


alias jump='python3 ~/platformer_nightmare.py'
alias spiders="nohup mpv --no-video --volume=70 /home/sayori/null_and_void.mp3 > /dev/null 2>&1 & python3 ~/spider_test/spider_verify.py; pkill -9 -f null_and_void.mp3"
alias snake='python3 ~/embedded_snake/snake_standalone.py'


# === MEME AUDIO STARTUP ===
if [ "$VTE_VERSION" ] || [ "$TERM" = "xterm-256color" ]; then
    nohup mpv --no-video --volume=80 /home/sayori/bottom3.mp3 > /dev/null 2>&1 &
fi

# === THE NATIVE BIG TEXT CRASH OUT ===
echo -e "\e[1;31m" # Switch text color to bold red

# Line 1: Top half, then bottom half
echo -e "\e#3WE GON' CRASH OUT LIKE THE FUCKIN' STOCK MARKET"

# Line 2: Top half, then bottom half
echo -e "\e#3IT'S A SHARK TANK, GRAB HIS CUBAN AND MARK IT"

echo -e "\e[0m" # Reset terminal color back to default
alias jump2='python3 ~/wingding_void/main.py'
alias jump3='python3 ~/wingding_void/level2.py'
alias jump4='python3 ~/wingding_void/jump4_nightmare.py'
alias purge="nohup mpv --no-video --volume=65 /home/sayori/dont_forget.mp3 > /dev/null 2>&1 & python3 ~/wingding_void/shadow_assassin.py; pkill -9 -f dont_forget.mp3"
alias gaster="nohup mpv --no-video --volume=65 /home/sayori/enigmatic_encounter.mp3 > /dev/null 2>&1 & MUSIC_PID=$! && python3 ~/wingding_void/gaster_fight.py; kill -9 $MUSIC_PID 2>/dev/null"

alias purist='cd /home/sayori/doki/ddlcpurist/ddlcpurist && gamescope -f -w 1280 -h 720 -- ./DDLC.sh'
alias relapse='cd /home/sayori/doki/ddlcrelapse/ddlcrelapse && gamescope -f -w 1280 -h 720 -- ./DDLC.sh'
alias snafu='cd /home/sayori/doki/ddlcsnafu/ddlcsnafu/ && gamescope -f -w 1280 -h 720 -- ./DDLC.sh'

alias assassination2='python3 /home/sayori/HISgames/shadow_contract.py'
alias voidracer='python3 /home/sayori/HISgames/void_racer.py'
alias chaos="python3 ~/HISgames/chaos_arena.py"
