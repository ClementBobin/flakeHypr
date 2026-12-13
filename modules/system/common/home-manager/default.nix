{ self, ... }:
{
  flake.modules.nixos.common =
    # Wires modules/hm/hosts/<host> to the host's primary user.
    { lib, inputs, vars, pkgs-unstable, ... }:
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = {
          inherit inputs vars pkgs-unstable;
        };
        users.${vars.user} = {
          imports = [
            self.modules.homeManager.common
            self.modules.homeManager.${vars.hostname}
          ];
          home.stateVersion = lib.mkDefault "26.05";
        };
      };
    };
}
