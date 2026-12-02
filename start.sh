
#!/data/data/com.termux/files/usr/bin/bash

# Debian XFCE Desktop Launcher
# Requires Debian, XFCE and Termux:X11 to be installed.

set -e

echo "Starting Termux:X11..."

pkill -x termux-x11 2>/dev/null || true

termux-x11 :1 -legacy-drawing >/dev/null 2>&1 &

sleep 2

am start -n com.termux.x11/.MainActivity >/dev/null 2>&1 || \
am start -n com.termux.x11/com.termux.x11.MainActivity >/dev/null 2>&1 || true

sleep 2

echo "Starting Debian XFCE..."

proot-distro login debian --shared-tmp -- bash -c '
    export DISPLAY=:1
    dbus-launch --exit-with-session startxfce4
'
