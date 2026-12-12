# Inventory of the machines this flake builds. Add a host here, then create
# hosts/<name>/, modules/system/hosts/<name>/ and modules/hm/hosts/<name>/.
{ lib, ... }:
let
  inherit (lib) mkOption types;

  hostType = types.submodule {
    options = {
      user = mkOption {
        type = types.str;
        default = "mirage";
        description = "Primary user of the machine.";
      };
      homeManager = mkOption {
        type = types.enum [ "hydenix" "upstream" ];
        default = "hydenix";
        description = "Which Home Manager input provides the NixOS module.";
      };
      allowBroken = mkOption {
        type = types.bool;
        default = false;
        description = "Allow packages marked as broken.";
      };
      deploy.hostname = mkOption {
        type = types.nullOr types.str;
        default = null;
        description = "Address for deploy-rs. Null means the host is not deployed remotely.";
      };
    };
  };
in
{
  options.meta.hosts = mkOption {
    type = types.attrsOf hostType;
    default = { };
    description = "Machines built by this flake.";
  };

  config.meta.hosts = {
    oak = { };
    birch-seed = {
      user = "fanny";
      homeManager = "upstream";
    };
    cedar.homeManager = "upstream";
    fern.allowBroken = true;
    pine = { };
  };
}
