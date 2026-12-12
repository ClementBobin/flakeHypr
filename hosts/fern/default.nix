{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/hosts/fern
  ];

  system.stateVersion = "26.05";
}
