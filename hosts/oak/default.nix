{ inputs, config, lib, ... }:
let
  hardware-modules = inputs.hydenix.lib.inputs.nixos-hardware.nixosModules;
in
{
  imports = [
    ./hardware-configuration.nix

    hardware-modules.asus-fa507nv
    hardware-modules.common-pc-ssd
    hardware-modules.common-hidpi
    hardware-modules.common-pc-laptop
  ];

  hardware = {
    asus.battery.chargeUpto = 60;
    nvidia = {
      prime.amdgpuBusId = lib.mkForce "PCI:36:0:0";
      package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "595.99.02";
        sha256_64bit = "sha256-6HR3lYv3YwcFSTJL1a1slI66btIQ5EAFs+/4SUD24ew=";
        sha256_aarch64 = "sha256-CCqHZTN2KNOZ4yZp2rDcuRJp9pHfRw47k4m4dWnS/2w=";
        openSha256 = "sha256-T36x/jx8yQ8l3LFp1rZIrTfcSwbGy8YSAvXOUSptpb4=";
        settingsSha256 = "sha256-GYCcnxfKPrTCrsmd25sMyzfC5cqJQJx0c31haooyTYM=";
        persistencedSha256 = "sha256-VyKtF/HdHPQrHHK6opSO69M72LmnGZtauuchj9uuje8=";
      };
    };
  };

  virtualisation.vmVariant.systemd.services.battery-charge-threshold.enable = lib.mkForce false;

  boot.kernelParams = [ "amdgpu.freesync_video=0" ];

  system.stateVersion = "26.05";
}
