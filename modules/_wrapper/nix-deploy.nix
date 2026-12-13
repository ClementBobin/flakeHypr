{ writeShellApplication, deploy-rs, nixos-rebuild }:
writeShellApplication {
  name = "nix-deploy";
  runtimeInputs = [
    deploy-rs
    nixos-rebuild
  ];
  text = ''
    usage() {
      echo "usage: nix-deploy <build|push> <host>   (run from the flake root)" >&2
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
