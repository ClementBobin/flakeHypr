{
  flake.modules.nixos.pine =
    { vars, ... }:
    {
      imports = [
      ];

      users.users.${vars.user}.extraGroups = [ "video" "lp" "scanner" ];

      modules.system = {
        nix.nix-garbage = {
          enable = true;
          autoOptimiseStore = true;
        };
        networks.vpn = [ "tailscale" ];
      };
    };
}
