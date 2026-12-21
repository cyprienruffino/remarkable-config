# AppLoad apps, built by reNix from their sources (flake.nix's inputs)
{ inputs, ... }:

{
  remarkable.appload.apps = {
    dice.src = inputs.dice;
    rechords.src = inputs.rechords;
    rescoreable.src = inputs.rescoreable;
    recrossable.src = inputs.recrossable;
    sudoku.src = inputs.sudoku;
  };
}
