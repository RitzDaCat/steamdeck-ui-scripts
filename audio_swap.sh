#!/bin/bash


# Hint: You can get your device names by running the command: pactl list short sinks
# Define your two devices
HEADSET="alsa_output.usb-Logitech_G733_Gaming_Headset-00.analog-stereo"
SPEAKERS="alsa_output.pci-0000_0f_00.6.analog-stereo"

# Get current default sink
CURRENT_SINK=$(pactl get-default-sink)

# Toggle logic
if [ "$CURRENT_SINK" = "$HEADSET" ]; then
    NEW_SINK="$SPEAKERS"
    NOTIFY_MSG="Switched to Speakers"
    ICON="audio-speakers"
else
    NEW_SINK="$HEADSET"
    NOTIFY_MSG="Switched to G733 Headset"
    ICON="audio-headphones"
fi

# Set the new default
pactl set-default-sink "$NEW_SINK"

# Move all active audio streams to the new device immediately
pactl list sink-inputs short | cut -f1 | while read -r stream; do
    pactl move-sink-input "$stream" "$NEW_SINK"
done

# Send a desktop notification
notify-send -t 1500 -i "$ICON" "Audio Output" "$NOTIFY_MSG"
