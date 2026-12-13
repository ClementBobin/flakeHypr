{ self, ... }:
{
  flake.modules.homeManager.fern =
    {
      imports = [
        self.modules.homeManager.hydenix
      ];

      desktops.hydenix = {
        enable = true;
        hostname = "fern";
      };
    };
}
