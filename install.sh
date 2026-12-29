#!/bin/bash
# puts script-buttons in ~/.local/bin and switches the desktop icons over. No root needed. Undo: script-buttons-off
cd "$(dirname "$(readlink -f "$0")")" || exit 1
/usr/bin/python3 - <<'P' || { echo "
Missing something. Install these with your package manager, then run this again:
  Arch, CachyOS:       gtk3 gtk-layer-shell python-gobject python-cairo
  Debian, Ubuntu, Pop: python3-gi python3-gi-cairo gir1.2-gtk-3.0 gir1.2-gtklayershell-0.1
  Fedora:              gtk3 gtk-layer-shell python3-gobject python3-cairo
  Void:                gtk+3 gtk-layer-shell python3-gobject python3-cairo"; exit 1; }
import cairo, gi
gi.require_version("Gtk", "3.0"); gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gtk, GtkLayerShell
P
s=$(pgrep -u "$USER" -x cosmic-session | head -1)
[ -n "$s" ] || { echo "COSMIC isn't running here."; exit 1; }
p=$(tr '\0' '\n' < "/proc/$s/environ" | sed -n 's/^PATH=//p')
first=$(PATH="$p" /bin/bash -c 'IFS=:; for d in $PATH; do [ "$d" = "$HOME/.local/bin" ] && { echo yes; exit; }; [ -x "$d/cosmic-files-applet" ] && exit; done')
[ "$first" = yes ] || { echo "COSMIC has to look in ~/.local/bin before /usr/bin, and it doesn't yet.
Put  export PATH=\"\$HOME/.local/bin:\$PATH\"  in ~/.profile, log out and in, then run this again."; exit 1; }
mkdir -p ~/.local/bin ~/.cache
mkdir -p "${XDG_DATA_HOME:-$HOME/.local/share}/script-buttons/icons" && cp icons/* "${XDG_DATA_HOME:-$HOME/.local/share}/script-buttons/icons/" || exit 1
for f in script-buttons cosmic-files-applet script-buttons-off; do install -m 755 "$f" ~/.local/bin/ || exit 1; done
pkill -u "$USER" -f '^(/usr/bin/)?cosmic-files-applet$'; pkill -u "$USER" -f 'python3 .*/script-buttons$'; sleep 5
if ! pgrep -u "$USER" -f 'python3 .*/script-buttons$' > /dev/null; then   # COSMIC normally starts it by itself; if not, start it with COSMIC's own settings
  for v in WAYLAND_DISPLAY XDG_RUNTIME_DIR DBUS_SESSION_BUS_ADDRESS XDG_CURRENT_DESKTOP; do
    x=$(tr '\0' '\n' < "/proc/$(pgrep -u "$USER" -x cosmic-panel | head -1)/environ" | sed -n "s/^$v=//p"); [ -n "$x" ] && export "$v=$x"; done
  setsid -f ~/.local/bin/cosmic-files-applet > /dev/null 2>&1 < /dev/null; sleep 3
fi
pgrep -u "$USER" -f 'python3 .*/script-buttons$' > /dev/null && echo "Done. Right-click the desktop and pick "New button…". To undo: script-buttons-off" || { echo "It didn't start. Look in ~/.cache/desktop-icons.log"; exit 1; }
