{
  perSystem =
    { pkgs, self', ... }:
    {
      devShells.default = pkgs.mkShell {
        packages = [
          pkgs.age
          pkgs.deploy-rs
          pkgs.nh
          pkgs.nixfmt
          pkgs.sops
          pkgs.ssh-to-age
          self'.packages.ops-deploy
        ];
      };
    };
}
