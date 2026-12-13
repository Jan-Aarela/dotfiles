#!/bin/bash

# Kill previous wofi sessions and quit, else execute script
killall wofi && exit 0

# Start wofi with selections
SELECTED=$(echo -e "󰗑\n󰌪\n󰓅" | wofi -dmenu -p "Power Profiles" -s ~/.config/wofi/icon.css -i -c ~/.config/wofi/power)

case "$SELECTED" in
    "󰓅")
        powerprofilesctl set performance &
        paplay ~/.config/sounds/chirp.mp3
        ;;
    "󰗑")
        powerprofilesctl set balanced &
        paplay ~/.config/sounds/chirp.mp3
        ;;

    "󰌪")
        powerprofilesctl set power-saver &
        paplay ~/.config/sounds/chirp.mp3
        ;;
esac
