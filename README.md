# My reMarkable tablets

The home-manager configuration of my Paper Pro and Paper Pro Move, with
[reNix](https://github.com/cyprienruffino/reNix).

- `home/`: what both tablets have, one module per folder.
- `hosts/<tablet>/`: what only one has.

From the PC: `nix run github:cyprienruffino/reNix#deploy -- --host root@<tablet>`
(`root@10.11.99.1` over USB). It cross-compiles reNix's apps on the PC; the
tablet only fetches and links.
On a tablet: `home-manager switch --flake .`
