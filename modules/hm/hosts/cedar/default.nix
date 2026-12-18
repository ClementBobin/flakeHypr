{
  flake.modules.homeManager.cedar =
    {
      config,
      ...
    }:

    {
      imports = [
      ];

      config.modules.hm = {
        shell = {
          tools.enable = true;
          disk-usage.tools = [ "gdu" ];
        };
        dev = {
          environments.ides = [ "vs-code" ];
          environments.containers = {
            engine = [ "podman" ];
            enableSocket = true;
            hostUid = 1001;
            tui.enable = true;
            overrideAliases = true;
          };
          languages = {
            php.enable = true;
            dotnet = {
              enable = true;
              extraPackages = [ "dotnet-ef" ];
            };
            node.enable = true;
            python.enable = true;
          };
          tools = {
            git-action.packages = [ "act" ];
            nix.enable = true;
            prisma.enable = true;
          };
        };
        extra.syncthing-ignore = {
          enable = true;
          runAtStartup = true;
          excludedDirs = [ "node_modules" "vendor" "dist" "build" ".cache" ];
        };
      };
    };
}
