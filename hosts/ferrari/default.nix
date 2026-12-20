# The Paper Pro (imx8mm-ferrari): what only it has
{ config, inputs, pkgs, ... }:

{
  # To work on the tablet itself: git and OpenSSH (instead of Dropbear's
  # client), and a C/C++ toolchain. Programs built with it link against
  # Nix's glibc, so they run on the tablet with Nix there.
  home.packages = with pkgs; [
    git
    openssh
    gcc
    gnumake
    cmake
    ninja
    pkg-config
    gdb
    micro
    # Runs AppLoad apps off-screen, to test them (from remarkable-tools)
    config.remarkable.packages.appload-run.package
  ];
  remarkable.packages = inputs.remarkable-tools.renixPackages;

  # A terminal inside xochitl
  remarkable.xovi.extensions.literm = { };
}
