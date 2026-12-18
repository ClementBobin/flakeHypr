# Turns the inventory in meta.nix into nixosConfigurations and packages.
{
  inputs,
  self,
  lib,
  config,
  ...
}:
let
  inherit (config.meta) hosts;

  nixpkgsConfig = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "electron-39.8.10"
      "electron-41.9.1"
      "electron-41.10.6"
      "electron-41.10.7"
      "rider-2026.2.4"
    ];
  };

  mkHost =
    name: host:
    let
      system = "x86_64-linux";
      pkgs = import inputs.nixpkgs {
        inherit system;
        config = nixpkgsConfig // {
          inherit (host) allowBroken;
        };
        overlays = [ inputs.hydenix.overlays.default ];
      };
      pkgs-unstable = import inputs.nixpkgs-unstable {
        inherit system;
        config = nixpkgsConfig;
      };
    in
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs system pkgs-unstable;
        vars = {
          inherit (host) user;
          hostname = name;
        };
      };
      modules = [
        { nixpkgs.pkgs = pkgs; }
        # Hydenix's Home Manager matches the release of the pinned nixpkgs.
        inputs.hydenix.lib.inputs.home-manager.nixosModules.home-manager
        inputs.hydenix.nixosModules.default
        self.modules.nixos.common
        self.modules.nixos.${name}
        ../hosts/${name}
      ];
    };
in
{
  imports = [ inputs.flake-parts.flakeModules.modules ];

  systems = [ "x86_64-linux" ];

  flake.nixosConfigurations = lib.mapAttrs mkHost hosts // {
    default = self.nixosConfigurations.oak;
  };

  perSystem =
    { system, pkgs, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config = nixpkgsConfig;
      };
      _module.args.pkgs-unstable = import inputs.nixpkgs-unstable {
        inherit system;
        config = nixpkgsConfig;
      };

      packages =
        lib.mapAttrs (name: _: self.nixosConfigurations.${name}.config.system.build.toplevel) hosts
        // {
          fluxer = pkgs.callPackage ./_wrapper/fluxer.nix { };
          maestro-studio = pkgs.callPackage ./_wrapper/maestro-studio.nix { };
          nix-deploy = pkgs.callPackage ./_wrapper/nix-deploy.nix { };
          scalar = (pkgs.callPackage ./_wrapper/scalar.nix { config = { }; }).scalarApp;
          velo = pkgs.callPackage ./_wrapper/velo.nix { };
        };
    };
}
