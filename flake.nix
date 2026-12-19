{
  description = "My reMarkable tablets (Paper Pro and Paper Pro Move), with reNix";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    reNix = {
      # reNix isn't published yet: the local checkout
      url = "git+file:///home/cyprien/dev/reNix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, reNix, ... }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-linux;

      # A tablet's configuration: reNix's modules, everything in home/, and
      # the tablet's own modules
      tablet = modules: home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit reNix; };
        modules = [ reNix.homeModules.default ./home ] ++ modules;
      };
    in
    {
      # home-manager picks the entry for the tablet's hostname
      homeConfigurations = {
        "root@imx8mm-ferrari" = tablet [ ./hosts/ferrari ]; # Paper Pro
        "root@imx93-chiappa" = tablet [ ./hosts/chiappa ]; # Paper Pro Move
      };

      # The installer runs home-manager from here, at the version locked above
      packages.aarch64-linux.home-manager = home-manager.packages.aarch64-linux.default;
    };
}
