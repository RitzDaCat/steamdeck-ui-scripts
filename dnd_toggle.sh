#!/bin/bash

# KDE Plasma Do Not Disturb Toggle
# Requires: qdbus (usually part of qt-tools or qt6-tools on Arch)

# Check current status
# We use qdbus to query the property
STATUS=$(qdbus org.kde.plasmashell /org/kde/NotificationManager org.kde.NotificationManager.doNotDisturb)

if [ "$STATUS" = "true" ]; then
    # Currently enabled, so disable it
    qdbus org.kde.plasmashell /org/kde/NotificationManager org.kde.NotificationManager.setDoNotDisturb false
    notify-send -t 1500 -i "notifications-enabled" "Do Not Disturb" "Disabled 🔔"
else
    # Currently disabled, so enable it
    qdbus org.kde.plasmashell /org/kde/NotificationManager org.kde.NotificationManager.setDoNotDisturb true
    # We force a notification even if DND is on (often DND allows critical/some notifications, or we just rely on the HUD)
    # Note: This notification might be suppressed by the mode itself depending on user settings!
    notify-send -u critical -t 1500 -i "notifications-disabled" "Do Not Disturb" "Enabled 🔕"
fi
