#!/bin/bash
set -euo pipefail

# Parrot Party - Opens N terminals with ascii.live/parrot
# Usage: curl -fsSL https://raw.githubusercontent.com/Nihilantropy/4fun/main/parrot-party.sh | bash
# Usage with custom count: curl -fsSL https://raw.githubusercontent.com/Nihilantropy/4fun/main/parrot-party.sh | bash -s 5

N=${1:-10}

echo "🦜 Starting $N parrot terminals..."

for i in $(seq 1 "$N"); do
    if [[ -n "${WSL_DISTRO_NAME:-}" ]]; then
        # WSL detected - use Windows commands
        cmd.exe /c start cmd /k "curl ascii.live/parrot" &
    elif command -v gnome-terminal &> /dev/null; then
        gnome-terminal -- bash -c "curl ascii.live/parrot; exec bash" &
    elif command -v konsole &> /dev/null; then
        konsole -e bash -c "curl ascii.live/parrot; exec bash" &
    elif command -v xfce4-terminal &> /dev/null; then
        xfce4-terminal -e "bash -c 'curl ascii.live/parrot; exec bash'" &
    elif command -v xterm &> /dev/null; then
        xterm -e bash -c "curl ascii.live/parrot; exec bash" &
    elif command -v tilix &> /dev/null; then
        tilix -e "bash -c 'curl ascii.live/parrot; exec bash'" &
    elif command -v terminator &> /dev/null; then
        terminator -e "bash -c 'curl ascii.live/parrot; exec bash'" &
    else
        echo "No supported terminal found. Install gnome-terminal, konsole, xfce4-terminal, xterm, tilix, or terminator"
        exit 1
    fi
    sleep 0.1
done

echo "🎉 Launched $N parrot terminals!"
