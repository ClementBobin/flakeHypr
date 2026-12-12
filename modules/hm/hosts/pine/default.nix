{
  imports = [
    ../cedar
    ../../desktops/hydenix/shellHydenix.nix
  ];

  desktops.hydenix = {
    enable = true;
    hostname = "pine";
  };
}
