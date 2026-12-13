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
      cfg = config.desktops.caelestia;
      configShell = import ./_configShell.nix { inherit lib config; };
    in
    {
      imports = [
        inputs.caelestia-shell.homeManagerModules.default
      ];

      options.desktops.caelestia.enable = mkOption {
        type = types.bool;
        default = false;
        description = "Enable Caelestia desktop configuration";
      };

      config = mkIf cfg.enable {
        programs.caelestia = {
          enable = true;
          systemd = {
            enable = false; # if you prefer starting from your compositor
            target = "graphical-session.target";
            environment = [];
          };
          cli = {
            enable = true; # Also add caelestia-cli to path
            settings = {
              theme.enableGtk = false;
            };
          };
        };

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
