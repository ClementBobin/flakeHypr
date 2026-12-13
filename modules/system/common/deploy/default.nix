{
  flake.modules.nixos.common =
    { lib, config, vars, ... }:
    let
      cfg = config.modules.system.deploy;
    in
    {
      options.modules.system.deploy.enable = lib.mkEnableOption ''
        receiving remote deployments. Turns on SSH and makes the primary user a
        trusted Nix user, which is equivalent to root access
      '';

      config = lib.mkIf cfg.enable {
        modules.system.security.ssh.enable = true;
        nix.settings.trusted-users = [ vars.user ];
      };
    };
}
