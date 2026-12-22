# My reMarkable tablets

The configuration of my reMarkable Paper Pro and Paper Pro Move, with
[reNix](https://github.com/cyprienruffino/reNix): everything added to the
tablets beyond reMarkable's own software, from Nix. It can serve as an
example of a reNix configuration.

## What's in it

On both tablets:

- AppLoad apps: [Dice & Life](https://github.com/cyprienruffino/remarkable-dice),
  [reChords](https://github.com/cyprienruffino/reChords),
  [reScoreable](https://github.com/cyprienruffino/reScoreable),
  [reCrossable](https://github.com/cyprienruffino/recrossable),
  [Sudoku](https://github.com/cyprienruffino/reSudoku) and
  [reTerm](https://github.com/cyprienruffino/reTerm), with its settings;
- xovi, and the extensions AppLoad, qt-resource-rebuilder and
  [xochitl-helpers](https://github.com/cyprienruffino/xochitl-helpers);
- from Vellum's recipes: tripletap, rm-shot (with framebuffer-spy and
  xovi-message-broker), and the quicksettings-clock-serif QML patch, a
  clock in the quick settings menu;
- the shell's time zone.

On the Paper Pro, a development machine: git, OpenSSH, a C/C++ toolchain,
Claude Code (from nixpkgs-unstable) with instructions about the tablet
([AGENTS.md](hosts/ferrari/AGENTS.md)), and `appload-run` from
[reNix-devtools](https://github.com/cyprienruffino/reNix-devtools).

On the Paper Pro Move, from Vellum's recipes: the rm-stylus and rm-pdfium
extensions, the bluetooth-settings (with qt-command-executor) and
ghostbuster QML patches; and my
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
