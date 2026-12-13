{
  description = "flakeHypr - NixOS and Home Manager configuration on hydenix";

  # Inputs are pinned by tack: see .tack/pins.toml.
  outputs =
    { self, ... }@args:
    let
      inputs =
        (import ./.tack) {
          overrides = args.tackOverrides or { };
          flakeInputs = args;
        }
        // {
          inherit self;
        };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        ./modules/meta.nix
        ./modules/parts.nix
        ./modules/devshell.nix
        ./modules/formatter.nix
        ./modules/deploy.nix
      ];
    };
}
