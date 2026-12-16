{
  inputs = {
    # Base inputs.
    nixpkgs-legacy.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-legacy-small.url = "github:NixOS/nixpkgs/nixos-26.05-small";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-small.url = "github:NixOS/nixpkgs/nixos-26.11-small";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";

    burrow.url = "github:EllieBytes/burrow";
    burrow.inputs.flake-parts.follows = "flake-parts";

    # NixOS inputs.
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    home-unstable.url = "github:nix-community/home-manager/master";
    home-unstable.inputs.nixpkgs.follows = "nixpkgs-unstable";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    agenix.url = "github:ryantm/agenix";
    agenix.inputs.nixpkgs.follows = "nixpkgs";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser.inputs.home-manager.follows = "home-manager";

    lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

    shb.url = "github:ibizaman/selfhostblocks";
    shb.inputs.nixpkgs.follows = "nixpkgs";

    nix-mineral.url = "github:nix-community/nix-mineral";
    nix-mineral.inputs.nixpkgs.follows = "nixpkgs";
    nix-mineral.inputs.flake-parts.follows = "flake-parts";

    cosmic-applets-collection.url = "github:wingej0/ext-cosmic-applets-flake";
    cosmic-applets-collection.inputs.nixpkgs.follows = "nixpkgs";

    # Home-Manager inputs.

    cosmic-manager.url = "github:HeitorAugustoLN/cosmic-manager";
    cosmic-manager.inputs.flake-parts.follows = "flake-parts";
    cosmic-manager.inputs.home-manager.follows = "home-manager";
    cosmic-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Flake inputs.
    devshell.url = "github:numtide/devshell";
    devshell.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{ flake-parts, burrow, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        burrow.flakeModule
        inputs.devshell.flakeModule
        ./parts
      ];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      burrow.root = ./.;

      burrow.builders.nixos.searchPaths.containers = ./containers;
    };
}
