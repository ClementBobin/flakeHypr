{
  flake.modules.nixos.common =
    { lib, config, ... }:
    let
      cfg = config.modules.system.security.fail2ban;
    in
    {
      options.modules.system.security.fail2ban.enable = lib.mkEnableOption "fail2ban";

      config = lib.mkIf cfg.enable {
        services.fail2ban = {
          enable = true;
          maxretry = lib.mkDefault 5;
        };
      };
    };
}
