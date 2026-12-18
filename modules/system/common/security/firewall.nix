{
  flake.modules.nixos.common =
    { lib, config, ... }:
    let
      cfg = config.modules.system.security.firewall;
    in
    {
      options.modules.system.security.firewall = {
        enable = lib.mkEnableOption "the NixOS firewall with a per-host port list";
        allowedTCPPorts = lib.mkOption {
          type = lib.types.listOf lib.types.port;
          default = [ ];
          description = "TCP ports open to the network.";
        };
      };

      config = lib.mkIf cfg.enable {
        networking.firewall = {
          enable = true;
          inherit (cfg) allowedTCPPorts;
        };
      };
    };
}
