#!/usr/bin/env bash

SIGNAL_USER_FLAGS_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/signal-desktop-flags.conf"
SIGNAL_USER_FLAGS=()

# Allow users to override command-line options
if [[ -f $SIGNAL_USER_FLAGS_FILE ]]; then
  while IFS= read -r line; do
    [[ -z $line || $line == \#* ]] && continue
    SIGNAL_USER_FLAGS+=("$line")
  done < "$SIGNAL_USER_FLAGS_FILE"
fi

# Launch
exec /opt/Signal/signal-desktop "${SIGNAL_USER_FLAGS[@]}" "$@"
