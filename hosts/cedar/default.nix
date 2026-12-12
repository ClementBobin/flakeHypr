# Proxmox LXC container: no hardware-configuration.nix.
{ modulesPath, ... }:
{
  imports = [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
    ../../modules/system/hosts/cedar
  ];

  nix.settings.sandbox = false;
  proxmoxLXC = {
    manageNetwork = false;
    privileged = true;
  };
  security.pam.services.sshd.allowNullPassword = true;
  services.fstrim.enable = false; # handled by the Proxmox host

  services.resolved.settings.Resolve = {
    Cache = true;
    CacheFromLocalhost = true;
  };

  system.stateVersion = "26.05";
}
