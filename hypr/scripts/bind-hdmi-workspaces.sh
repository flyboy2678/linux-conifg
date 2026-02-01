#!/bin/bash

HDMI_MONITOR="HDMI-A-1"
PRIMARY_MONITOR="eDP-1"

# Check if the second monitor is connected and active
if hyprctl monitors | grep -q "$HDMI_MONITOR" && ! hyprctl monitors | grep "$HDMI_MONITOR" | grep -q "disabled: true"; then
    # Assign workspaces to HDMI-A-1
    hyprctl keyword workspace "1,monitor:$HDMI_MONITOR"
    hyprctl keyword workspace "3,monitor:$HDMI_MONITOR"
    hyprctl keyword workspace "4,monitor:$HDMI_MONITOR"
fi

