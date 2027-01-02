# My reMarkable tablets

The configuration of my own reMarkable Paper Pro and Paper Pro Move, with
[reNix](https://github.com/cyprienruffino/reNix). It's a personal setup,
shared as an example of a reNix configuration. To install any of these
apps yourself, follow its own README: most install without reNix.

## What's in it

On both tablets:

- AppLoad apps: [Dice & Life](https://github.com/cyprienruffino/remarkable-dice),
  [reChords](https://github.com/cyprienruffino/reChords),
  [reScore](https://github.com/cyprienruffino/reScore),
  [reCrosswords](https://github.com/cyprienruffino/reCrosswords),
  [Sudoku](https://github.com/cyprienruffino/reSudoku),
  [reTerm](https://github.com/cyprienruffino/reTerm) with its settings, and
  [Locale settings](https://github.com/cyprienruffino/locale-settings)
  with my time zone;
- [remarkable-wayland-appload](https://github.com/cyprienruffino/remarkable-wayland-appload),
  with FeatherPad;
- [remarkable-sync-anything](https://github.com/cyprienruffino/remarkable-sync-anything),
  syncing reScore's scores;
- xovi, and the extensions AppLoad, qt-resource-rebuilder,
  [xochitl-helpers](https://github.com/cyprienruffino/xochitl-helpers) and
  [remarkable-widgets](https://github.com/cyprienruffino/remarkable-widgets);
- from Vellum's recipes: tripletap, rm-shot, and the
  quicksettings-clock-serif QML patch, a clock in the quick settings menu.

On the Paper Pro, a development machine: git, OpenSSH, a C/C++ toolchain,
Claude Code (from nixpkgs-unstable) with instructions about the tablet
([AGENTS.md](hosts/ferrari/AGENTS.md)), and `appload-run` from
[reNix-devtools](https://github.com/cyprienruffino/reNix-devtools).

On the Paper Pro Move: the
[rmfakecloud installer](https://github.com/cyprienruffino/rmfakecloud-installer);
from Vellum's recipes, the rm-stylus and rm-pdfium extensions, and the
bluetooth-settings and ghostbuster QML patches; and my
[notebook templates](https://github.com/cyprienruffino/remarkable-templates).

## Layout

- [flake.nix](flake.nix): the inputs (reNix, home-manager, the apps'
  repositories) and one configuration per tablet, by hostname.
- [home/](home): what both tablets have, a module per folder.
- [hosts/](hosts): what only one has, by its hostname's codename
  (`ferrari` is the Paper Pro, `chiappa` the Move).

## Using it

On a tablet, from a checkout:

```sh
home-manager switch --flake .
```

or from a PC:

```sh
nix run github:cyprienruffino/reNix#deploy -- --host root@10.11.99.1 --config .
```

The packages come ready-made from reNix's binary cache once `nix flake
update` has locked the repositories' latest commits.
