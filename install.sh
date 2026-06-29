#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  exec sudo "$0" "$@"
fi

echo "INSTALLER: copy gmpublish"
DEST="/usr/bin/gmpublish"
cp gmpublish.sh "$DEST"
chmod -R 755 "$DEST"
