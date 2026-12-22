# xovi and its extensions, from reNix's catalogue (built from their
# upstream sources, cached by reNix's CI), and xochitl-helpers from its own
# source (flake.nix's inputs). Each tablet adds its own in hosts/.
{ inputs, ... }:

{
  remarkable.xovi = {
    enable = true;
    # Pressing the power button three times starts xovi (~/xovi/start)
    tripletap.enable = true;

    extensions = {
      appload = { };
      qt-resource-rebuilder = { };
      framebuffer-spy = { };
      xovi-message-broker = { };
      rm-shot = { };
      xochitl-helpers.src = inputs.xochitl-helpers;
    };
  };

  # From Vellum's recipes: a clock in the quick settings menu
  remarkable.vellum.packages = [ "quicksettings-clock-serif" ];
}
