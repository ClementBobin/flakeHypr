{
  flake.modules.nixos.oak =
    { vars, ... }:
    {
      imports = [
      ];

      users.users.${vars.user}.extraGroups = [ "video" "lp" "scanner" "adbusers" ];

      services.teamviewer.enable = true;
      home-manager.backupFileExtension = "bak";

      modules.system = {
        security.firewall = {
          enable = true;
          allowedTCPPorts = [ 8080 4433 3000 3003 ];
        };
        nix = {
          polkit.enable = true;
          secretspec.enable = true;
          tack.enable = true;
        };
        games = {
          clients = ["steam"];
          losslessScaling = true;
          steamtinkerlauncher = true;
          #gamemode.enable = true;
        };
        virtualisation = {
          enable = true;
          engines = ["docker"];
          wine.enable = true;
        };
        networks.vpn = ["tailscale" "openfortivpn" "openvpn"];
        # virtualisation.enable = true;
        # server.storage.syncthing = {
        #   enable = true;
        #   dirSync = "/home/${vars.user}";
        #   subDir = "Documents";
        # };
        server.print = {
          enable = true;
          browsed.enable = true;
          shared.enable = true;
          gui.enable = true;
        };
        security = {
          passwordManager.backend = ["bitwarden"];
        };
        dev = {
          languages.android.enable = true;
          environments.enable = true;
        };
        hardware.powersave = {
          enable = true;
          architecture = "amd";
          enableBenchmarkTools = true;
          forcePerfOnAC = false;
          batteryHealth = {
            enable = true;
            chargeThresholds = {
              start = 55;
              stop = 60;
            };
          };
          managePowerProfiles = false;
          disk = [ "nvme0n1" "nvme1n1" ];
          asus.enable = true;
        };
      };
    };
}
