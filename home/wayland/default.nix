# GUI apps, run in remarkable-wayland-appload, a Wayland compositor (its module
# comes from its flake: flake.nix): its launcher ("GUI apps" in AppLoad)
# lists those installed, and reTerm runs those started in its shell.
{ pkgs, ... }:

{
  programs.remarkable-wayland-appload.enable = true;

  # GUI apps in the profile: the launcher lists them, reTerm's shell runs
  # them by name
  home.packages = [ pkgs.featherpad ];

  # Not in reNix's binary cache: renix-deploy cross-compiles them on the PC
  remarkable.packages.remarkable-wayland-appload.deploy = true;
  remarkable.packages.remarkable-wayland-appload-launcher.deploy = true;
}
