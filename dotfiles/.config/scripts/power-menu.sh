#!/bin/sh
# Odyssey power menu — fuzzel
CHOICE=$(printf "Logout\nReboot\nSuspend\nShutdown" | \
    fuzzel --dmenu --prompt " Power: ")

case "$CHOICE" in
    Logout)   labwc --exit ;;
    Reboot)   loginctl reboot ;;
    Suspend)  loginctl suspend ;;
    Shutdown) loginctl poweroff ;;
esac
