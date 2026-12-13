{ self, ... }:
{
  flake.modules.homeManager.pine =
    {
      imports = [
        self.modules.homeManager.cedar
        self.modules.homeManager.hydenix
      ];

      desktops.hydenix = {
        enable = true;
        hostname = "pine";
      };
    };
}
