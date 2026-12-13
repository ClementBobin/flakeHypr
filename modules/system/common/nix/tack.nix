{
  flake.modules.nixos.common =
    { lib, config, pkgs, pkgs-unstable, ... }:
    let
      cfg = config.modules.system.nix.tack;
    in
    {
      options.modules.system.nix.tack.enable =
        lib.mkEnableOption "Tack lock manager for Nixpkgs";

      config = lib.mkIf cfg.enable {
        environment.systemPackages = [
          pkgs-unstable.tack
        ];
      };
    };
}
