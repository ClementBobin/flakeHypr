{ inputs, vars, ... }:
let
  hardware-modules = inputs.hydenix.inputs.nixos-hardware.nixosModules;
in
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/hosts/birch-seed

    hardware-modules.common-pc-ssd
    hardware-modules.common-hidpi
    hardware-modules.common-pc-laptop
  ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    useOSProber = true;
  };

  # KDE Plasma desktop.
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.displayManager.autoLogin = {
    enable = true;
    user = vars.user;
  };

  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };
  console.keyMap = "fr";

  system.stateVersion = "26.05";
}
