{
  description = "My reMarkable tablets (Paper Pro and Paper Pro Move), with reNix";

  inputs = {
    reNix.url = "github:cyprienruffino/reNix";
    # reNix's nixpkgs: what reNix's binary cache has builds for
    nixpkgs.follows = "reNix/nixpkgs";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # My apps (home/appload, home/xovi)
    dice = { url = "git+https://github.com/cyprienruffino/remarkable-dice?submodules=1"; flake = false; };
    rechords = { url = "git+https://github.com/cyprienruffino/reChords?submodules=1"; flake = false; };
    # Verovio is a git submodule
    rescoreable = { url = "git+https://github.com/cyprienruffino/reScoreable?submodules=1"; flake = false; };
    recrossable = { url = "github:cyprienruffino/recrossable"; flake = false; };
    xochitl-helpers = { url = "github:cyprienruffino/xochitl-helpers"; flake = false; };
    # The PC's tools, and appload-run for the tablet
    remarkable-tools = {
      url = "github:cyprienruffino/remarkable-tools";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.xochitl-helpers.follows = "xochitl-helpers";
    };
    # reTerm, with its module (home/reterm)
    reterm = {
      url = "github:cyprienruffino/reTerm";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, reNix, reterm, ... }@inputs:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-linux;

      # A tablet's configuration: reNix's modules, reTerm's, everything in
      # home/, and the tablet's own modules
      tablet = modules: home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit reNix inputs; };
        modules = [ reNix.homeModules.default reterm.homeModules.default ./home ] ++ modules;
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
