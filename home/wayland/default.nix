# GUI apps, each an AppLoad app run in remarkable-wayland, a Wayland
# compositor (its module comes from its flake: flake.nix)
{ pkgs, ... }:

{
  programs.remarkable-wayland = {
    enable = true;
    apps = {
      featherpad = {
        name = "FeatherPad";
        command = [ "${pkgs.featherpad}/bin/featherpad" ];
      };
      gtk-demo = {
        name = "GTK demo";
        command = [ "${pkgs.gtk4.dev}/bin/gtk4-demo" ];
      };
    };
  };

  # Not in reNix's binary cache: renix-deploy cross-compiles it on the PC
  remarkable.packages.remarkable-wayland.deploy = true;
}
