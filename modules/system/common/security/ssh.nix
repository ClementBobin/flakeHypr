{
  flake.modules.nixos.common =
    { lib, config, vars, ... }:
    let
      cfg = config.modules.system.security.ssh;
    in
    {
      options.modules.system.security.ssh = {
        enable = lib.mkEnableOption "OpenSSH with key-only logins";
        authorizedKeys = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Public keys allowed to log in as the primary user.";
        };
      };

      config = lib.mkIf cfg.enable {
        assertions = [
          {
            assertion = cfg.authorizedKeys != [ ];
            message = "modules.system.security.ssh: add a public key to authorizedKeys, password logins are disabled.";
          }
        ];
        services.openssh = {
          enable = true;
          settings = {
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            PermitRootLogin = "no";
          };
        };
        users.users.${vars.user}.openssh.authorizedKeys.keys = cfg.authorizedKeys;
      };
    };
}
