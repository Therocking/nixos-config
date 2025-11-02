{ ... }:
{
  imports = [
    ./bootloader.nix
    ./network.nix
    ./security.nix
    ./user.nix
    ./openssh.nix
    ./services.nix
    ./virtualization.nix
    ./hardware.nix
    ./program.nix
    ./system.nix
    ./wayland.nix
    ./bootloader.nix
    ./user.nix
  ];
}
