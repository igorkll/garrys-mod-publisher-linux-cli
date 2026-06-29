#!/bin/bash
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <addon_name> [workshop_id]"
    exit 1
fi

ADDON_NAME=$1
WORKSHOP_ID=$2

BIN_PATH="$HOME/.local/share/Steam/steamapps/common/GarrysMod/bin"
ADDONS_PATH="$HOME/.local/share/Steam/steamapps/common/GarrysMod/garrysmod/addons"
ADDON_PATH="$ADDONS_PATH/$ADDON_NAME"
GMA_PATH="$ADDONS_PATH/$ADDON_NAME.gma"

if [ ! -d "$ADDON_PATH" ]; then
    echo "Error: Addon folder '$ADDON_PATH' not found."
    exit 1
fi
if [ ! -f "$ADDON_PATH/icon.jpg" ]; then
    echo "Warning: icon.jpg not found in '$ADDON_PATH'."
fi

cd "$BIN_PATH"

echo PACKAGING...
"$BIN_PATH/gmad_linux" create -folder "$ADDON_PATH" -out "$GMA_PATH"

if [ -n "$WORKSHOP_ID" ]; then
    echo UPDATING...
    "$BIN_PATH/gmpublish_linux" update -addon "$GMA_PATH" -icon "$ADDON_PATH/icon.jpg" -id "$WORKSHOP_ID"
else
    echo PUBLISHING...
    "$BIN_PATH/gmpublish_linux" create -addon "$GMA_PATH" -icon "$ADDON_PATH/icon.jpg"
fi

echo COMPLETED!
