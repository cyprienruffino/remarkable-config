# reTerm, the terminal (its module comes from its flake: flake.nix)
{ ... }:

{
  programs.reterm = {
    enable = true;
    # ~/.config/reterm/config.toml
    settings = {
      layout = "qwerty";
      keymap = "auto";
      auto-rotate = true;
      rotation = "none";
      auto-refresh = 1024;
      repeat-delay = 600;
      repeat-rate = 25;
    };
  };
}
