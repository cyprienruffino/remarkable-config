# AppLoad apps, built by reNix from their sources (flake.nix's inputs)
{ inputs, ... }:

{
  remarkable.appload.apps = {
    dice.src = inputs.dice;
    rechords.src = inputs.rechords;
    rescore.src = inputs.rescore;
    recrosswords.src = inputs.recrosswords;
    sudoku.src = inputs.sudoku;
  };

  # The time zone and keyboard layout, set from the tablet (reNix's
  # locale-settings app)
  remarkable.localeSettings.enable = true;
}
