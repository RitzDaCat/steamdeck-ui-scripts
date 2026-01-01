#!/bin/bash

# Lock the screen immediately
# This command works on most systemd-based distributions (Arch, Fedora, Ubuntu, etc.)
# and respects your desktop environment's lock settings (KDE, GNOME, etc.)
loginctl lock-session
