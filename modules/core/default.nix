{ ... }:
{
  imports = [
    ./bootloader.nix
    ./hardware.nix
    ./openssh.nix
    #./xserver.nix
    ./network.nix
    ./nh.nix
    ./pipewire.nix
    ./program.nix
    ./security.nix
    ./services.nix
    ./steam.nix
    ./system.nix
    ./user.nix
    ./wayland.nix
    ./sway/sway.nix
    ./virtualization.nix
  ];
}
