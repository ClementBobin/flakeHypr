{
  flake.modules.nixos.common =
    # Settings for `nixos-rebuild build-vm`, shared by every host.
    # Nothing here applies to the real machine.
    { lib, vars, ... }:
    {
      virtualisation.vmVariant = {
        # Plain-text password, used only inside the VM.
        users.users.${vars.user}.initialPassword = lib.mkForce "test";

        virtualisation = {
          diskSize = lib.mkDefault 20480; # MB
          memorySize = lib.mkDefault 8192; # MB
          cores = lib.mkDefault 4;
          qemu.options = [
            "-vga none"
            "-device virtio-vga-gl"
            "-display gtk,gl=on"
          ];
        };
      };
    };
}
