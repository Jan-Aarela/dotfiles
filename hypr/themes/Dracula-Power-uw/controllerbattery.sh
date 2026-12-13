#!/bin/bash

# Get info
DEVICE_PATH=$(upower -e 2>/dev/null | grep -E 'controller|joystick|gamepad' | head -n 1)
LEVEL=$(upower -i "$DEVICE_PATH" 2>/dev/null | grep percentage | awk '{print $2}' | tr -d '%')
ICON=󰊴

# If devices is off, output off state.
if [[ -z $LEVEL ]]; then
    CLASS=off
    printf '{"text": "%s %s", "class": "%s", "alt": "%s"}\n' "$ICON" "Off" "$CLASS" "Controller offline"
    exit 0
fi

# Else, output controller level
if [[ $LEVEL -le 0 ]]; then
    CLASS=critical
elif [[ $LEVEL -le 25 ]]; then
    CLASS=low
fi

printf '{"text": "%s", "class": "%s", "alt": "%s"}\n' "$ICON $LEVEL%" "$CLASS" "Controller Power Level"
