{
  perSystem =
    { pkgs, pkgs-unstable, self', ... }:
    {
      devShells.default = pkgs.mkShell {
        packages = [
          pkgs.bitwarden-cli
          pkgs.deploy-rs
          pkgs.nh
          pkgs.nixfmt
          pkgs-unstable.secretspec
          pkgs-unstable.tack
          self'.packages.ops-deploy
        ];

        SECRETSPEC_PROVIDER = "bw://";
      };
    };
}
