# deploy-rs nodes, generated for every host with `deploy.hostname` in meta.nix.
# The target needs modules.system.deploy.enable and must already be installed.
{ inputs, self, lib, config, ... }:
let
  targets = lib.filterAttrs (_: host: host.deploy.hostname != null) config.meta.hosts;
in
{
  flake.deploy.nodes = lib.mapAttrs (name: host: {
    inherit (host.deploy) hostname;
    profiles.system = {
      sshUser = host.user;
      user = "root";
      interactiveSudo = true;
      path = inputs.deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.${name};
    };
  }) targets;

  perSystem =
    { system, ... }:
    {
      checks = lib.optionalAttrs (targets != { }) (
        inputs.deploy-rs.lib.${system}.deployChecks self.deploy
      );
    };
}
