{
  flake.modules.nixos.cedar =
    {
      imports = [
      ];

      hydenix = {
        audio.enable = false;
        sddm.enable = false;
        boot.enable = false;
        hardware.enable = false;
        system.enable = false;
      };

      modules.system = {
        nix.nix-garbage = {
          enable = true;
          autoOptimiseStore = true;
        };
        networks.vpn = [ "tailscale" ];
      };
    };
}
