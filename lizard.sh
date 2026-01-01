#!/bin/bash

# Play a custom sound effect using paplay (PulseAudio/PipeWire)
# Hint: You need to specify the correct path to your audio file below.
# paplay supports WAV, FLAC, OGG, and other formats supported by libsndfile.
# MP3 support depends on your distribution's libsndfile build.

SOUND_FILE="/home/ritz/Music/lizard.mp3"

# Check if file exists to prevent errors
if [ -f "$SOUND_FILE" ]; then
    paplay "$SOUND_FILE"
else
    notify-send -u critical "Lizard Error" "Sound file not found!\nPlease edit lizard.sh with the correct path."
fi
