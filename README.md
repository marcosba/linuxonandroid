<p align="center">
  <img src="assets/banner.svg" alt="Debian XFCE on Android" width="100%">
</p>

# Debian XFCE on Android via Termux and Termux:X11

Run a lightweight Linux desktop environment on an Android device without rooting it.

This project automates the installation of **Debian + XFCE** inside Termux and uses **Termux:X11** to display the graphical desktop. It is intended for Android phones and tablets, including Samsung devices used with Samsung DeX.

The goal is to provide a practical Linux desktop environment that can be launched directly from Android, using the phone's screen or an external monitor, keyboard, and mouse.

> **Important:** This project does not turn Android into a native Linux installation. Debian runs inside a PRoot environment managed by Termux. It does not replace Android, require root access, or provide the same hardware access as a conventional Linux installation.

## Features

- Automated installation of Debian.
- XFCE desktop environment.
- Graphical terminal, file manager, text editor, image viewer, and archive manager.
- Termux:X11 integration.
- No root access required.
- Designed to work with external keyboards, mice, and monitors.
- Suitable for use with Samsung DeX.
- A separate launcher script for starting the desktop after installation.

## How it works

The setup consists of three components:

| Component | Purpose |
|---|---|
| Android | The operating system running on your phone or tablet. |
| Termux | Provides a Linux command-line environment and package manager. |
| Debian + PRoot | Runs the Debian distribution without root access. |
| Termux:X11 | Provides the X11 display server and Android graphical interface. |
| XFCE | Provides the Linux desktop environment. |

The graphical session works approximately like this:

1. Termux starts the Termux:X11 server.
2. The Termux:X11 Android application displays the graphical session.
3. Termux launches Debian using PRoot.
4. Debian starts XFCE.
5. XFCE applications appear in the Termux:X11 window.

## Requirements

Before installing, prepare the following:

### Hardware

- An Android phone or tablet with an ARM64 processor.
- Enough free internal storage for Debian and its applications. Several gigabytes are recommended.
- A stable internet connection during installation.
- A keyboard and mouse are recommended for desktop use.
- An external monitor and a compatible dock are optional.

### Software

You need:

1. **Termux**, installed from a single distribution source.
2. **Termux:X11**, including its Android APK and its Termux package.

Do not mix Termux installations from different sources. For example, do not combine a Google Play Termux installation with an incompatible Termux:X11 APK build.

Termux:
https://github.com/termux/termux-app

Termux:X11:
https://github.com/termux/termux-x11

Termux:X11 releases:
https://github.com/termux/termux-x11/releases

### Installing the Termux:X11 Android application

The installer script installs the Termux-side package, but it cannot silently install the separate Android application.

Download the appropriate APK from the official Termux:X11 releases page and install it through Android.

For most ARM64 phones, use the ARM64 APK. The universal APK is another option when available.

Do not use APK builds that require a different shared UID or incompatible signing configuration.

## Installation

### 1. Install Termux

Install Termux and open it.

Update its package index:

```bash
pkg update
pkg upgrade -y
```

### 2. Download the project

Clone this repository:

```bash
pkg install -y git
git clone https://github.com/marcosba/linuxonandroid.git
cd linuxonandroid
```

Alternatively, download the repository as a ZIP file and extract it inside Termux.

### 3. Run the installer

Make the script executable:

```bash
chmod +x install.sh
```

Run it:

```bash
./install.sh
```

The installer will:

1. Update Termux packages.
2. Install `proot-distro`.
3. Enable the X11 package repository.
4. Install the Termux:X11 companion package.
5. Ask for confirmation before removing an existing Debian installation.
6. Install a fresh Debian environment.
7. Install XFCE and the selected desktop applications.
8. Create the desktop launcher script.

**Warning:** If you confirm a fresh installation, the existing Debian distribution will be removed. Files stored inside that Debian installation will be lost. Back up anything important first.

Files stored elsewhere in Termux are not intentionally removed.

### 4. Install the Android application

If you have not already installed Termux:X11, install its Android APK now.

Open the application once to make sure Android recognizes it.

## Starting the Linux desktop

After installation, open Termux and run:

```bash
./start.sh
```

The launcher will:

1. Start the Termux:X11 server.
2. Open the Termux:X11 Android application.
3. Enter Debian with the shared temporary directory.
4. Set the X11 display.
5. Start XFCE.

Keep Termux running while using the desktop.

To close the desktop, use XFCE's **Log Out** option. You can then close the Termux:X11 window.

## Included applications

The installer installs the following packages:

| Application | Purpose |
|---|---|
| XFCE | Desktop environment |
| XFCE Terminal | Terminal emulator |
| Thunar | File manager |
| Mousepad | Text editor |
| Ristretto | Image viewer |
| File Roller | Archive manager |
| D-Bus X11 | Desktop session support |
| DejaVu Fonts | General-purpose fonts |
| Liberation Fonts | Additional font compatibility |
| X11 utilities | Basic X11 tools |

You can install additional Debian applications from inside the Debian environment:

```bash
apt update
apt install PACKAGE_NAME
```

For example:

```bash
apt install firefox-esr
```

Application availability and performance depend on the device, Debian repositories, and the application's architecture requirements.

## Using Samsung DeX

This setup can be used with Samsung DeX.

A compatible USB-C dock or adapter can provide:

- HDMI output to an external monitor.
- USB ports for a keyboard and mouse.
- Power delivery while the phone is connected.

The Linux desktop appears through the Termux:X11 Android application.

A few things to keep in mind:

- DeX does not make Debian run natively.
- Some Android applications may behave differently in DeX.
- Mouse capture and pointer rendering can vary depending on the Android version, DeX version, dock, and Termux:X11 build.
- A mouse pointer issue does not necessarily mean XFCE itself is malfunctioning.

## Performance and limitations

This project is designed to provide a usable Linux desktop, not to replace a laptop or desktop computer.

### CPU and graphics

Debian runs through PRoot, which provides a userspace Linux environment rather than a virtual machine or native Linux boot.

Do not expect native GPU acceleration. Graphics rendering may use software rendering, depending on the device and configuration.

### Heat and battery

Long sessions, demanding applications, and external display output can increase power consumption and device temperature.

Avoid sustained heavy workloads if the phone becomes excessively hot.

### Hardware access

PRoot does not provide unrestricted access to Android hardware or kernel features.

Some applications may not work because they require:

- systemd;
- kernel modules;
- direct hardware access;
- privileged operations;
- native Linux graphics drivers;
- services that cannot run normally inside PRoot.

### Compatibility

This project targets ARM64 Android devices, but not every device or Android version is guaranteed to work.

Samsung DeX compatibility also depends on the phone, dock, Android version, and Termux:X11 version.

## Troubleshooting

### The desktop does not appear

Check that the Termux:X11 Android application is installed.

Then make sure you are launching the desktop from Termux, not from inside an existing Debian session.

Run:

```bash
./start.sh
```

### Debian reports errors involving systemd

This is expected in many PRoot environments. PRoot does not boot a conventional Linux system with systemd.

Do not attempt to install or start systemd as a workaround.

### The mouse pointer disappears or freezes

The pointer is handled through the Termux:X11 display path. Problems can occur between Android, DeX, mouse capture, and X11 rendering.

Try changing the mouse capture settings in the Termux:X11 Android application. The exact available settings depend on the installed build.

There is no universal fix for every Samsung DeX configuration.

### The screen is black

The launcher uses:

```bash
termux-x11 :1 -legacy-drawing
```

This option can help with some display problems, but it does not guarantee compatibility with every device.

### Debian cannot access the X11 display

Make sure the Debian session is started with:

```bash
proot-distro login debian --shared-tmp
```

The `--shared-tmp` option is important because Termux:X11 and Debian need to share the temporary directory.

## Uninstalling

To remove Debian:

```bash
proot-distro remove debian
```

To remove the Termux-side X11 package:

```bash
pkg uninstall termux-x11-nightly
```

You can also uninstall the Android Termux:X11 application through Android settings.

Removing Debian deletes the files stored inside that distribution. Back up anything important before doing so.

## Project structure

```text
.
├── README.md
├── install.sh
└── start.sh
```

- `README.md`: Documentation and instructions.
- `install.sh`: Automated Debian and XFCE installation.
- `start.sh`: Starts Termux:X11 and the XFCE desktop.

## Disclaimer

This is an independent community project. It is not affiliated with or endorsed by the Termux, Debian, XFCE, or Samsung development teams.

Use it at your own risk. Always back up important files before reinstalling or removing a Debian distribution.

## License

MIT License. See `LICENSE` for details.
