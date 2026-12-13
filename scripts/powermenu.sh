#!/bin/bash

# Kill previous wofi sessions and quit, else execute script
killall wofi && exit 0

# Start wofi with selections
SELECTED=$(echo -e "󰐥\n󰜉\n󰍃" | wofi -dmenu -i -p "Power Options" -s ~/.config/wofi/icon.css -c ~/.config/wofi/power)

# Checks if a selection is valid
if [[ $SELECTED == "󰐥" || $SELECTED == "󰜉" || $SELECTED == "󰍃" ]]; then

    # Ask confimation
    CONFIRMATION=$(echo -e "$SELECTED Sure?" | wofi -dmenu -i -p "$SELECTED?" -p "$SELECTED Sure?" -s ~/.config/wofi/icon.css -c ~/.config/wofi/confirm)

    # Case matching
    if [[ $CONFIRMATION == "$SELECTED Sure?" || $CONFIRMATION == "yes" || $CONFIRMATION == "Y" || $CONFIRMATION == "y" || $CONFIRMATION == " Yes" ]]; then

        case "$SELECTED" in
            "󰐥")
                notify-send "Shutting down!" &
                paplay ~/.config/sounds/shutdown.mp3
                systemctl poweroff
                ;;
            "󰜉")
                notify-send "Rebooting!" &
                paplay ~/.config/sounds/shutdown.mp3
                systemctl reboot
                ;;
            "󰍃")
                notify-send "Logging out!" &
                paplay ~/.config/sounds/shutdown.mp3
                hyprctl dispatch 'hl.dsp.exit()'
                ;;
        esac
    fi
fi
