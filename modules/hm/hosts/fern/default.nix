{
  imports = [
    ../../common
    ../../desktops/hydenix/shellHydenix.nix
  ];

  desktops.hydenix = {
    enable = true;
    hostname = "fern";
  };
}
