# xovi, AppLoad and qt-resource-rebuilder, from reNix's catalogue (built
# from their upstream sources, cached by reNix's CI), xochitl-helpers and
# remarkable-widgets from their own sources (flake.nix's inputs), and Vellum
# packages from their recipes. Each tablet adds its own in hosts/.
{ inputs, ... }:

{
  remarkable.xovi = {
    enable = true;
    # Pressing the power button three times starts xovi (~/xovi/start)
    tripletap.enable = true;

    extensions = {
      appload = { };
      qt-resource-rebuilder = { };
      xochitl-helpers.src = inputs.xochitl-helpers;
      # Widgets on document pages, from the document view's menu
      remarkable-widgets.src = inputs.remarkable-widgets;
    };
  };

  # From Vellum's recipes: screenshots (rm-shot), a clock in the quick
  # settings menu
  remarkable.vellum.packages = [ "rm-shot" "quicksettings-clock-serif" ];
}
