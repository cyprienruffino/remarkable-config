# My reMarkable tablets

The home-manager configuration of my Paper Pro and Paper Pro Move, with
[reNix](https://github.com/cyprienruffino/reNix).

- `home/`: what both tablets have, one module per folder.
- `hosts/<tablet>/`: what only one has.

On a tablet: `home-manager switch --flake .`. The apps come ready-made from
reNix's binary cache, which CI fills from each app's repo, once `nix flake
update` has locked their latest commits.

From the PC: `nix run github:cyprienruffino/reNix#deploy -- --host root@<tablet>`
(`root@10.11.99.1` over USB) switches the tablet too, and cross-compiles the
packages marked `deploy = true` (none for now) on the PC.
