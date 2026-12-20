# xovi extensions, built by reNix from their sources (flake.nix's inputs)
{ inputs, ... }:

{
  remarkable.xovi.extensions.rm-sdk.src = inputs.rm-sdk;
}
