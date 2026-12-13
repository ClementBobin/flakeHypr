{
  flake.modules.nixos.common =
    # SecretSpec and the Bitwarden CLI. Secrets are declared in secretspec.toml and
    # resolved at run time; nothing is decrypted at boot.
    { lib, config, pkgs, pkgs-unstable, ... }:
    let
      cfg = config.modules.system.nix.secretspec;
    in
    {
      options.modules.system.nix.secretspec.enable =
        lib.mkEnableOption "SecretSpec with the Bitwarden CLI";

      config = lib.mkIf cfg.enable {
        environment.systemPackages = [
          pkgs-unstable.secretspec
        ];
      };
    };
}
