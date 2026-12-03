#!/usr/bin/env bash
# Usage: ./tunnel.sh <username>
# Opens a local port forward to 127.0.0.1:3306 on fries.it.uu.se via SSH.

set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <username>" >&2
    exit 1
fi

USERNAME="$1"
SSH_HOST="fries.it.uu.se"
SSH_PORT=22
LOCAL_PORT=3307
REMOTE_HOST="127.0.0.1"
REMOTE_PORT=3306

if ! command -v autossh >/dev/null 2>&1; then
    echo "autossh is not installed." >&2
    exit 1
fi

# -M 0                : disable autossh's monitor port, rely on ServerAlive* instead
# -N                  : no remote command, just forward ports
# -L                  : local forward (local 3306 -> remote 127.0.0.1:3306)
# ExitOnForwardFailure: exit (so autossh restarts) if the forward can't be set up
exec autossh -M 0 -N \
    -o "ServerAliveInterval=30" \
    -o "ServerAliveCountMax=3" \
    -o "ExitOnForwardFailure=yes" \
    -L "${LOCAL_PORT}:${REMOTE_HOST}:${REMOTE_PORT}" \
    -p "${SSH_PORT}" \
    "${USERNAME}@${SSH_HOST}"
