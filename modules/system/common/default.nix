# Shared by every host. Features stay off unless a host module enables them.
{
  imports = [
    ./deploy
    ./dev
    ./games
    ./hardware
    ./home-manager
    ./networks
    ./nix
    ./security
    ./users
    ./virtualisation
    ./vm
  ];
}
