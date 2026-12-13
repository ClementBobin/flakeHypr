{ self, ... }:
{
  flake.modules.homeManager.oak =
    { pkgs, ... }:

    {
      imports = [
        #self.modules.homeManager.hydenix
        self.modules.homeManager.caelestia
      ];

      config = {
        # desktops.hydenix = {
        #   enable = true;
        #   hostname = "oak";
        #   random = "all";
        # };

        desktops.caelestia.enable = true;

        home.packages = with pkgs; [
          flatpak
        ];

        modules.hm = {
          nh.flakePath = "~/Documents/dev/multi-stack-project/nixos/flakeHypr";
          shell = {
            tools.enable = true;
            disk-usage.tools = ["gdu"];
          };
          games = {
            mangohud = {
              enable = true;
              cpu.text = ["Ryzen 7 7435HS"];
              gpu.text = [ "AMD Rembrandt" "RTX 4060 Laptop" ];
            };
            enabledGames = ["minecraft"];
          };
          multimedia = {
            wallpaper-engine.enable = true;
            player = {
              clients = ["mpv" "jellyfin-client" "ani-cli"];
              jellyfin.rpc = true;
            };
          };
          documentation = {
            editors = ["onlyoffice"];
            obsidian.enable = true;
          };
          dev = {
            environments = {
              ides = ["vs-code" "datagrip" "rider"];
              containers = {
                engine = ["docker"];
                # enableSocket = true;
                # hostUid = 1001;
                tui.enable = true;
                overrideAliases = true;
              };
            };
            languages = {
              dotnet = {
                enable = true;
                extraPackages = ["dotnet-ef"];
              };
              node = {
                enable = true;
                packageManager = "bun";
              };
              python.enable = true;
              java.enable = true;
            };
            tools = {
              nix.enable = true;
              #gitleaks.enable = false;
              prisma.enable = true;
              opencode.enable = true;
              maestro.enable = true;
            };
          };
          communication = {
            teams.enable = true;
            mail.services = ["velo"];
          };
          utilities = {
            api.clients = ["scalar"];
            time-tracker.enabledTrackers = ["solidtime"];
          };
          # extra.syncthing-ignore = {
          #   enable = true;
          #   excludedDirs = ["node_modules" "vendor" "storage" ".idea"];
          # };
        };
      };
    };
}
