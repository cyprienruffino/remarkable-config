# xovi extensions, built by reNix from their sources (flake.nix's inputs)
{ inputs, ... }:

{
  remarkable.xovi.extensions.xochitl-helpers.src = inputs.xochitl-helpers;
}
