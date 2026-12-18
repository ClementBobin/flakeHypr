{
  flake.modules.homeManager.common =
    { pkgs, lib, config, ... }:

    let
      cfg = config.modules.hm.dev.tools.maestro;

      maestro-studio = pkgs.callPackage ../../../../_wrapper/maestro-studio.nix { };
    in
    {
      options.modules.hm.dev.tools.maestro = {
        enable = lib.mkEnableOption "Enable Maestro development environment";
      };

      config = lib.mkIf cfg.enable {
        home.packages = (with pkgs; [
          maestro-studio
          maestro
        ]);
      };
    };
}
