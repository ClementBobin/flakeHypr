{
  flake.modules.homeManager.common =
    { lib, config, ... }:
    let
      cfg = config.modules.hm.nh;
    in
    {
      imports = [







      ];

      options.modules.hm.nh = {
        enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enable Home Manager configuration for this host";
        };
        clean.extraArgs = lib.mkOption {
          type = lib.types.str;
          default = "--keep-since 4d --keep 3";
          description = "Extra arguments for NH clean up";
        };
        flakePath = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = "Absolute path to the flake, or null";
        };
      };

      config = {
        programs = {
          nh = {
            enable = cfg.enable;
            clean = {
              enable = cfg.enable;
              extraArgs = cfg.clean.extraArgs;
            };
            flake = cfg.flakePath;
          };
        };
      };
    };
}
