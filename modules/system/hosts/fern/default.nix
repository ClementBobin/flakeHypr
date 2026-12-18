{
  flake.modules.nixos.fern =
    { vars, ... }:
    {
      imports = [
      ];

      hydenix = {
        timezone = "America/Vancouver";
        locale = "en_CA.UTF-8";
        boot.enable = false; # replaced by modules.system.hardware.boot
      };

      users.users.${vars.user} = {
        # Weak first-boot password: change it with `passwd` after installing.
        initialPassword = vars.user;
        extraGroups = [ "video" ];
      };

      modules.system = {
        hardware = {
          autologin.enable = false;
          boot.enable = true;
        };
        games.clients = [ "steam" ];
        networks.wol = {
          enable = true;
          interface = "enp7s0";
        };
      };
    };
}
