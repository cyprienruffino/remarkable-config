# The Paper Pro (imx8mm-ferrari): what only it has
{ pkgs, ... }:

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
  ];
}
