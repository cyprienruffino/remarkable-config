# The Paper Pro (imx8mm-ferrari): what only it has
{ config, inputs, pkgs, pkgsUnstable, ... }:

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
    # Runs AppLoad apps off-screen, to test them (from renix-devtools)
    config.remarkable.packages.appload-run.package
    # From nixpkgs-unstable, which follows its releases closely
    pkgsUnstable.claude-code
  ];
  remarkable.packages = inputs.renix-devtools.renixPackages;

  # Claude Code's instructions about this tablet (AGENTS.md), and its
  # settings
  home.file = {
    ".claude/AGENTS.md".source = ./AGENTS.md;
    ".claude/CLAUDE.md".text = "@AGENTS.md\n";
    ".claude/settings.json".text = builtins.toJSON { theme = "auto"; };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "cyprienruffino";
      user.email = "1642894+cyprienruffino@users.noreply.github.com";
      core.editor = "micro";
    };
  };
}
