# The Paper Pro Move (imx93-chiappa): what only it has
{ config, inputs, ... }:

let
  templates = config.remarkable.packages.custom-templates.package;
in
{
  remarkable.xovi = {
    # Notebook templates, added to xochitl's (remarkable-templates): before
    # xochitl starts with xovi, undone before it starts without
    scripts = {
      pre-start.custom-templates = "${templates}/bin/custom-templates";
      pre-stock.custom-templates = "${templates}/bin/custom-templates-stop";
    };
  };
  # From Vellum's recipes: the stylus buttons' events for QML (rm-stylus),
  # xochitl's libpdfium for extensions (rm-pdfium), a Bluetooth settings
  # page for keyboards, a 5-finger tap that refreshes the whole screen
  remarkable.vellum.packages = [ "rm-stylus" "rm-pdfium" "bluetooth-settings" "ghostbuster" ];

  # Syncing with rmfakecloud on bob, instead of reMarkable's cloud: the
  # rmfakecloud installer app switches between them
  remarkable.rmfakecloud = {
    enable = true;
    url = "https://rmfakecloud.soup.ovh";
  };

  remarkable.packages.custom-templates = {
    src = inputs.remarkable-templates;
    recipe = "${inputs.remarkable-templates}/package.nix";
  };

  # Instructions about this tablet for Claude Code (AGENTS.md)
  home.file = {
    ".claude/AGENTS.md".source = ./AGENTS.md;
    ".claude/CLAUDE.md".text = "@AGENTS.md\n";
  };
}
