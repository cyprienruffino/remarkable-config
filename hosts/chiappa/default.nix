# The Paper Pro Move (imx93-chiappa): what only it has
{ config, inputs, ... }:

let
  templates = config.remarkable.packages.custom-templates.package;
in
{
  remarkable.xovi = {
    extensions = {
      qt-command-executor = { };
      rm-stylus = { };
      rm-pdfium = { };
    };
    patches = [ "bluetooth-settings" "ghostbuster" ];

    # Notebook templates, added to xochitl's (remarkable-templates): before
    # xochitl starts with xovi, undone before it starts without
    scripts = {
      pre-start.custom-templates = "${templates}/bin/custom-templates";
      pre-stock.custom-templates = "${templates}/bin/custom-templates-stop";
    };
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

  ssh.authorizedKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKERGEA1KJk8vQxl+FQLUXRTBjbSlUNJg0aPogFDMF2q cyprien@nixos"
  ];
}
