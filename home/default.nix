
{ pkgs, ... }:
{
  programs.home-manager.enable = true;
  xdg.enable = true;

  imports = [
    ./hypr.nix
    ./kitty.nix
    ./p10k/p10k.nix
    ./btop.nix
    ./ssh.nix                         # ssh config
    ./zsh
    ./lazygit.nix
    ./git.nix
    ./cava.nix                        # audio visualizer
    ./discord.nix                     # discord
    ./fastfetch/fastfetch.nix
    ./nvim.nix
  ];

  # Keep user packages tiny/minimal
  home.packages = with pkgs; [ ];
}
