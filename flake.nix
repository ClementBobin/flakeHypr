{
  description = "flakeHypr - NixOS and Home Manager configuration on hydenix";

  inputs = {
    # The system nixpkgs follows hydenix to avoid two diverging package sets.
    nixpkgs.follows = "hydenix/nixpkgs";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";

    # Local checkout of hydenix. Elsewhere, override it:
    #   --override-input hydenix github:ClementBobin/hydenix/v1.19.0
    hydenix.url = "path:/home/mirage/Documents/dev/multi-stack-project/nixos/hydenix";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-gaming.url = "github:fufexan/nix-gaming";
    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    linux-wallpaper-engine.url = "github:jagrat7/linux-wallpaper-engine";

    deploy-rs = {
      url = "github:serokell/deploy-rs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        ./modules/meta.nix
        ./modules/parts.nix
        ./modules/devshell.nix
        ./modules/formatter.nix
        ./modules/deploy.nix
      ];
    };
}
