{
  flake.modules.nixos.common =
    { lib, pkgs, vars, ... }:
    {
      programs.zsh.enable = lib.mkDefault true;

      users.users.${vars.user} = {
        isNormalUser = true;
        extraGroups = [ "wheel" "networkmanager" ];
        shell = pkgs.zsh;
      };

      hydenix = {
        enable = true;
        hostname = lib.mkDefault vars.hostname;
        timezone = lib.mkDefault "Europe/Paris";
        locale = lib.mkDefault "fr_FR.UTF-8";
      };
    };
}
