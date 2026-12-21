# This machine: a reMarkable Paper Pro Move

You are running on the tablet itself, as root: a reMarkable Paper Pro Move
("Chiappa", 954×1696 screen). The user reaches you over SSH or from reTerm,
a terminal on the tablet's e-ink screen.

## Hardware and system

- NXP i.MX93: 2 Cortex-A55 cores (ARMv8.2-A, aarch64), 2 GB of RAM.
- reMarkable OS ("Codex Linux", built with Yocto), Linux 6.12.
- glibc 2.43, Qt 6.10. systemd and udev are there; Python and compilers
  are not.
- `/bin/sh` is bash. The everyday commands (`ls`, `head`, `grep`, `ps`...)
  are BusyBox's: they take fewer options than GNU's (`head -n 5`, not
  `head -5`), and there's no `ldd` (use `/lib/ld-linux-aarch64.so.1 --list`).

## Where things can go

- `/` is read-only and small. `/etc`, `/var/lib`, `/var/cache`... are
  overlays on a tmpfs: changes there are lost at reboot. `/tmp` is a tmpfs
  (~1 GB of RAM).
- `/home` (encrypted, ~45 GB) is the only persistent, writable place: work
  in `/home/root`. Firmware updates replace the system, not `/home`.
- Don't remount `/` read-write or change the system unless the user asks:
  it's the reMarkable's own, and an update overwrites it anyway.

## Software: Nix

Everything added to this tablet comes from Nix (reNix) and the user's
home-manager configuration, which lives on their PC: apps, xovi and its
extensions, tools, and their settings files. Programs are in
`~/.nix-profile/bin`, on the PATH.

- This tablet is for reading and writing, not development: there's no
  compiler, git or OpenSSH client. For a one-off, `nix shell
  nixpkgs#PACKAGE` (e.g. `nix shell nixpkgs#gcc nixpkgs#gnumake`). To add a
  program for good, ask the user: it goes in their configuration.
- Don't install anything by hand (into `~/.local/bin`, AppLoad's folder,
  xovi's...): the next switch would move it aside. Files home-manager
  manages are links into `/nix/store`, read-only: change them through the
  configuration.
- With only 2 cores, builds are slow: anything sizeable is better built on
  the user's PC, which can deploy to the tablet.
- The cores are ARMv8.2-A, newer than the Paper Pro's: a binary built for
  this tablet with `-march=armv8.2-a` crashes on a Paper Pro.

## Running programs from elsewhere

Most aarch64 Linux programs built against glibc ≤ 2.43 run as they are:
static binaries, Debian/Ubuntu arm64 packages whose libraries are present.
Check a binary's libraries with `/lib/ld-linux-aarch64.so.1 --list ./prog`.
There is no X11 or Wayland: graphical apps go through AppLoad (below).

## The reMarkable side

- `xochitl` is the reMarkable interface (a Qt app, a systemd service).
  Restarting it (`systemctl restart xochitl`) closes the user's open
  document or app: ask first.
- xovi loads extensions into xochitl: `~/xovi/extensions.d/`. After a
  reboot it's started with `~/xovi/start`, or by pressing the power button
  three times (tripletap). On this tablet, xovi also adds the user's
  notebook templates, and three QML patches (bluetooth-settings,
  ghostbuster, quicksettings-clock-serif) change xochitl's interface.
- AppLoad (a xovi extension) runs the user's apps, in
  `~/xovi/exthome/appload/<app>/`. Its menu's Reload button picks up new
  or changed apps. reTerm (`reterm`), the terminal, is one.
- The apps keep their data in `~/.local/share/<app>`: it's the user's,
  don't change it unless asked.
- xochitl's log: `journalctl -u xochitl -f`; AppLoad and the apps it
  starts log there too.

## The terminal

In reTerm, the screen is e-ink: every redraw shows, and fast ones ghost.
Keep output short and avoid needless animation or repainting. The keyboard
is the reMarkable Type Folio, in the standard xkb layout of its language.
