{
  inputs,
  config,
  vars,
  lib,
  system,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  imports = [
    inputs.hydenix.inputs.home-manager.nixosModules.home-manager
    inputs.hydenix.nixosModules.default
    ./hardware-configuration.nix
    ../../modules/system/hosts/oak

    # === GPU-specific configurations ===
    inputs.hydenix.inputs.nixos-hardware.nixosModules.asus-fa507nv
    inputs.hydenix.inputs.nixos-hardware.nixosModules.common-pc-ssd
    inputs.hydenix.inputs.nixos-hardware.nixosModules.common-hidpi
    inputs.hydenix.inputs.nixos-hardware.nixosModules.common-pc-laptop
  ];

  home-manager = {
    backupFileExtension = "bak";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit inputs pkgs pkgs-unstable;
    };
    users."${vars.user}" = { ... }: {

      imports = [
        ../../modules/hm/desktops/hydenix/shellHydenix.nix
        ../../modules/hm/hosts/oak
      ];

      desktops.hydenix = {
        enable = true;
        hostname = "oak";
        random = "all";
      };

      home.packages = with pkgs; [
        flatpak
        cloudflared
      ];
    };
  };

  users.users.${vars.user} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "lp"
      "scanner"
      "adbusers"
    ];
    shell = pkgs.zsh;
  };

  hydenix = {
    enable = true;
    hostname = "oak";
    timezone = "Europe/Paris";
    locale = "fr_FR.UTF-8";
    #boot.kernelPackages = pkgs.linuxPackages_6_12;
  };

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

  networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 8080 4433 3000 3003 ];
    };
  };

  services.teamviewer.enable = true;

  boot.kernelParams = [
    "amdgpu.freesync_video=0"
  ];

  system.stateVersion = "26.05";
}