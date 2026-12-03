{
  description = "Home Manager configuration of SergSel2006";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = { 
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-flake = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nix-index-database,
      agenix,
      nix-flatpak,
      noctalia,
      lanzaboote,
      stylix,
      niri-flake,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      homeConfigurations."sergsel" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        # Specify your home configuration modules here, for example,
        # the path to your home.nix.
        modules = [
          ./homes/sergsel/home.nix
	  ./stylix.nix
          agenix.homeManagerModules.default
          nix-index-database.homeModules.default
          noctalia.homeModules.default
	  stylix.homeModules.stylix
	  niri-flake.homeModules.niri
	  niri-flake.homeModules.stylix
        ];

        # Optionally use extraSpecialArgs
        # to pass through arguments to home.nix
      };
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = [
          pkgs.nixd
	  pkgs.nixfmt
          pkgs.age
        ];
      };
      nixosConfigurations.Laptop-NixOS = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          lanzaboote.nixosModules.lanzaboote
          agenix.nixosModules.default
          ./systems/Laptop-NixOS/configuration.nix
	  ./stylix.nix
	  stylix.nixosModules.stylix
	  niri-flake.nixosModules.niri
          ({ pkgs, lib, ... }: {
            environment.systemPackages = [
              pkgs.sbctl
              agenix.packages.x86_64-linux.default
            ];

            # Lanzaboote currently replaces the systemd-boot module.
            # This setting is usually set to true in configuration.nix
            # generated at installation time. So we force it to false
            # for now.
            boot.loader.systemd-boot.enable = lib.mkForce false;

            boot.lanzaboote = {
              enable = true;
              pkiBundle = "/var/lib/sbctl";
            };
          })
        ];
      };
    };
}
