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

  # The time zone (the tablets' system clock is on UTC), applied from
  # reNix's locale-settings app
  remarkable.localeSettings = {
    enable = true;
    timezone = "Europe/Paris";
  };

  # reScore's scores, the same on both tablets, through reMarkable's cloud
  remarkable.syncAnything = {
    enable = true;
    paths = [ ".local/share/score/scores" ];
  };
}
