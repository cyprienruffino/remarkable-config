{
  description = "My reMarkable tablets (Paper Pro and Paper Pro Move), with reNix";

  inputs = {
    reNix.url = "github:cyprienruffino/reNix";
    # reNix's nixpkgs: what reNix's binary cache has builds for
    nixpkgs.follows = "reNix/nixpkgs";
    # For what must be recent (Claude Code): pkgsUnstable
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # My apps (home/appload, home/xovi)
    dice = { url = "git+https://github.com/cyprienruffino/remarkable-dice?submodules=1"; flake = false; };
    rechords = { url = "git+https://github.com/cyprienruffino/reChords?submodules=1"; flake = false; };
    # Verovio is a git submodule
    rescore = { url = "git+https://github.com/cyprienruffino/reScore?submodules=1"; flake = false; };
    recrosswords = { url = "github:cyprienruffino/reCrosswords"; flake = false; };
    sudoku = { url = "github:cyprienruffino/reSudoku"; flake = false; };
    # Notebook templates (hosts/chiappa)
    remarkable-templates = { url = "github:cyprienruffino/remarkable-templates"; flake = false; };
    xochitl-helpers = { url = "github:cyprienruffino/xochitl-helpers"; flake = false; };
    # Widgets on document pages (home/xovi)
    remarkable-widgets = { url = "github:cyprienruffino/remarkable-widgets"; flake = false; };
    # The PC's tools, and appload-run for the tablet
    renix-devtools = {
      url = "github:cyprienruffino/reNix-devtools";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.xochitl-helpers.follows = "xochitl-helpers";
    };
    # reTerm, with its module (home/reterm)
    reterm = {
      url = "github:cyprienruffino/reTerm";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # GUI apps in AppLoad, with its module (home/wayland)
    remarkable-wayland-appload = {
      url = "github:cyprienruffino/remarkable-wayland-appload";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nixpkgs-unstable, home-manager, reNix, reterm, remarkable-wayland-appload, ... }@inputs:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-linux;
      pkgsUnstable = import nixpkgs-unstable {
        system = "aarch64-linux";
        config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "claude-code";
      };

      # A tablet's configuration: reNix's modules, reTerm's,
      # remarkable-wayland-appload's, everything in home/, and the tablet's own modules
      tablet = modules: home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit reNix inputs pkgsUnstable; };
        modules = [
          reNix.homeModules.default
          reterm.homeModules.default
          remarkable-wayland-appload.homeModules.default
          ./home
        ] ++ modules;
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
