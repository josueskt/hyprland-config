#!/bin/bash
muted=$(pactl get-source-mute @DEFAULT_SOURCE@ | grep -oE 'yes|no')
volume=$(pactl get-source-volume @DEFAULT_SOURCE@ | awk '/Volume:/ {print $5; exit}')

if [ "$muted" = "yes" ]; then
  echo '{"text": "", "tooltip": "Micrófono apagado", "class": "muted"}'
else
  echo "{\"text\": \"$volume \", \"tooltip\": \"Micrófono activo ($volume)\", \"class\": \"unmuted\"}"
fi
