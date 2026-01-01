#!/bin/bash

# Toggle mute on the default microphone (source)
pactl set-source-mute @DEFAULT_SOURCE@ toggle

# Send a notification with the new status
# We check the status to send a relevant message
IS_MUTED=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')

if [ "$IS_MUTED" = "yes" ]; then
    notify-send -t 1500 -i "microphone-sensitivity-muted" "Microphone" "Muted 🔇"
else
    notify-send -t 1500 -i "microphone-sensitivity-high" "Microphone" "Unmuted 🎙️"
fi
