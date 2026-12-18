{
  flake.modules.nixos.common =
    { pkgs, lib, config, vars, ... }:

    let
      cfg = config.modules.system.dev.languages.android;
    in
    {
      options.modules.system.dev.languages.android = {
        enable = lib.mkEnableOption "Android development environment";
      };

      config = lib.mkIf cfg.enable {
        environment.systemPackages = with pkgs; [
          android-studio
          android-tools.out
        ];

        environment.shellAliases = {
          adb-restart = "adb kill-server && adb start-server && adb devices";
        };

        users.users.${vars.user}.extraGroups = [
          "adbusers"
          "kvm"
        ];
      };
    };
}
