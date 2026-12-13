{
  flake.modules.homeManager.caelestia =
    {
      inputs,
      lib,
      config,
      pkgs,
      vars,
      ...
    }:

    with lib;

    let
      cfg = config.desktops.hydenix;
      configShell = import ./_configShell.nix { inherit lib config; };
    in
    {
      imports = [
      ];

      config = mkIf cfg.enable {
        home = {
          file = {
            ".config/caelestia/hypr-user.lua" = {
              text = configShell.hyprlandConfig;
            };
            ".local/bin/nvidia-run" = {
              source = ../nvidia-run.sh;
              executable = true;
            };
          };
        };
      };
    };
}
