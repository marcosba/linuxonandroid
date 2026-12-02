
#!/data/data/com.termux/files/usr/bin/bash

# Debian XFCE Installer for Android / Termux
# Installs Debian, XFCE and Termux:X11 integration.
# No root access required.

set -Eeuo pipefail

PROJECT_NAME="Debian XFCE for Termux"
DEBIAN_NAME="debian"

clear

echo "============================================"
echo " $PROJECT_NAME"
echo "============================================"
echo
echo "This installer will:"
echo "  1. Update Termux packages."
echo "  2. Install proot-distro and Termux:X11."
echo "  3. Install a fresh Debian environment."
echo "  4. Install XFCE and desktop applications."
echo "  5. Create a desktop launcher."
echo
echo "WARNING:"
echo "An existing Debian installation will be removed."
echo "All files inside that Debian installation will be lost."
echo

read -r -p "Type YES to continue: " CONFIRMATION

if [[ "$CONFIRMATION" != "YES" ]]; then
    echo "Installation cancelled."
    exit 0
fi

echo
echo "[1/6] Updating Termux..."

pkg update -y
pkg upgrade -y

echo
echo "[2/6] Installing required Termux packages..."

pkg install -y proot-distro x11-repo
pkg install -y termux-x11-nightly

echo
echo "[3/6] Removing previous Debian installation, if present..."

proot-distro remove "$DEBIAN_NAME" 2>/dev/null || true

echo
echo "[4/6] Installing Debian..."

proot-distro install "$DEBIAN_NAME"

echo
echo "[5/6] Installing XFCE and desktop applications..."

proot-distro login "$DEBIAN_NAME" -- bash -c '
    set -e

    apt-get update

    DEBIAN_FRONTEND=noninteractive apt-get install -y \
        xfce4 \
        xfce4-terminal \
        thunar \
        mousepad \
        ristretto \
        file-roller \
        dbus-x11 \
        fonts-dejavu \
        fonts-liberation \
        x11-xserver-utils

    apt-get clean
'

echo
echo "[6/6] Creating the desktop launcher..."

cat > "$HOME/start.sh" <<'LAUNCHER'
#!/data/data/com.termux/files/usr/bin/bash

# Start Debian XFCE through Termux:X11.

set -e

echo "Starting Termux:X11..."

# Stop a previous X11 server instance, if any.
pkill -x termux-x11 2>/dev/null || true

# Start the X11 server.
termux-x11 :1 -legacy-drawing >/dev/null 2>&1 &

sleep 2

# Open the Android Termux:X11 application.
am start -n com.termux.x11/.MainActivity >/dev/null 2>&1 || \
am start -n com.termux.x11/com.termux.x11.MainActivity >/dev/null 2>&1 || true

sleep 2

echo "Starting Debian XFCE..."

proot-distro login debian --shared-tmp -- bash -c '
    export DISPLAY=:1
    dbus-launch --exit-with-session startxfce4
'
LAUNCHER

chmod +x "$HOME/start.sh"

echo
echo "============================================"
echo " INSTALLATION COMPLETED"
echo "============================================"
echo
echo "IMPORTANT:"
echo "Make sure the Termux:X11 Android APK is installed."
echo
echo "To start the Linux desktop, run:"
echo
echo "    ./start.sh"
echo
echo "The launcher was created in your Termux home directory:"
echo "    $HOME/start.sh"
echo
echo "Keep Termux running while using the desktop."
echo
echo "Enjoy your Debian XFCE environment!"
