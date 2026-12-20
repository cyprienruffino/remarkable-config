# The Paper Pro Move (imx93-chiappa): what only it has
{ ... }:

{
  remarkable.xovi = {
    extensions = {
      qt-command-executor = { };
      rm-stylus = { };
      rm-pdfium = { };
    };
    patches = [ "bluetooth-settings" "ghostbuster" ];
  };
}
