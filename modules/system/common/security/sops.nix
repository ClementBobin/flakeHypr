# Secrets with sops-nix. See secrets/*.example.yaml.
{ lib, config, inputs, ... }:
let
  cfg = config.modules.system.security.sops;
in
{
  imports = [ inputs.sops-nix.nixosModules.sops ];

  options.modules.system.security.sops = {
    enable = lib.mkEnableOption "sops-nix secrets";
    file = lib.mkOption {
      type = lib.types.path;
      description = "Encrypted sops file for this host.";
    };
  };

  config = lib.mkIf cfg.enable {
    sops = {
      defaultSopsFile = cfg.file;
      age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    };
  };
}
