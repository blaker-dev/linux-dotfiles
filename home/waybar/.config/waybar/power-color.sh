#!/usr/bin/env bash
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/power-color.lock"
flock -n 9 || exit 0

OUT="$HOME/.config/waybar/power-color.css"

get_profile() {
  gdbus call --system --dest net.hadess.PowerProfiles \
    --object-path /net/hadess/PowerProfiles \
    --method org.freedesktop.DBus.Properties.Get \
    net.hadess.PowerProfiles ActiveProfile 2>/dev/null |
    grep -oE "'[a-z-]+'" | tr -d "'"
}

update() {
  case "$(get_profile)" in
  performance) color="#c54e57" ;;
  power-saver) color="#5c7650" ;;
  *) color="#D68E57" ;;
  esac
  new="@define-color workspace-accent $color;"
  [[ -f $OUT && "$(<"$OUT")" == "$new" ]] && return
  echo "$new" >"$OUT"
  pkill -SIGUSR2 waybar
}

while true; do
  update
  sleep 2
done
