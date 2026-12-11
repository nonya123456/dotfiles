#!/usr/bin/env bash
t=${GODOT_CONSOLE_TIMEOUT:-60}
exec 3<>/dev/tcp/127.0.0.1/${GODOT_CONSOLE_PORT:-7777} || exit 1
printf '%s\n' "$1" >&3
read -r -t "$t" line <&3 || { echo "send.sh: no reply within ${t}s, or the game closed the connection" >&2; exit 1; }
echo "$line"
