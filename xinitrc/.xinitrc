#!/bin/sh

# Pass X environmental variables to dbus (needed for file chooser to work with gtk portal)
if [ -d /etc/X11/xinit/xinitrc.d ]; then
  for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
    [ -x "$f" ] && . "$f"
  done
  unset f
fi

xrandr --output HDMI-A-1 --mode 1920x1080 --rate 143.98

wal --theme $HOME/.config/modes/mode.json

xcape -e 'Control_L=Escape'

unclutter --timeout 1 &
tabbed -r 2 st -w '' &
pavucontrol &
xbindkeys &
wal_set.sh &
dunst &
polyset.sh &
exec bspwm


