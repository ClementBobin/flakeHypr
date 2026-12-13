{ writeShellApplication, deploy-rs, nixos-rebuild }:
writeShellApplication {
  name = "ops-deploy";
  runtimeInputs = [
    deploy-rs
    nixos-rebuild
  ];
  text = ''
    usage() {
      echo "usage: ops-deploy <build|push> <host>   (run from the flake root)" >&2
      exit 1
    }
    [ "$#" -eq 2 ] || usage

    case "$1" in
      build) nixos-rebuild build --flake ".#$2" ;;
      push) deploy ".#$2" ;;
      *) usage ;;
    esac
  '';
}
