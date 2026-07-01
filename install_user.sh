#!/bin/bash

echo "INSTALLER: copy gmpublish"
DEST="$HOME/.local/bin/gmpublish"
mkdir -p "$HOME/.local/bin"
cp gmpublish.sh "$DEST"
chmod -R 755 "$DEST"
