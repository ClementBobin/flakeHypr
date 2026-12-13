{
  flake.modules.nixos.common =
    # SecretSpec and the Bitwarden CLI. Secrets are declared in secretspec.toml and
    # resolved at run time; nothing is decrypted at boot.
    { lib, config, pkgs, pkgs-unstable, ... }:
    let
      cfg = config.modules.system.security.secretspec;
    in
    {
      options.modules.system.security.secretspec.enable =
        lib.mkEnableOption "SecretSpec with the Bitwarden CLI";

      config = lib.mkIf cfg.enable {
        environment.systemPackages = [
          pkgs.bitwarden-cli
          # The Bitwarden provider needs SecretSpec 0.18 or newer.
          pkgs-unstable.secretspec
        ];
      };
    };
}
