{ ... }:
{
  imports = [
    ./docker.nix
    ./xdg-mimes.nix
    #./browser.nix
    ./p10k/p10k.nix
    ./btop.nix                        # resouces monitor 
    ./alacritty.nix
    ./cava.nix                        # audio visualizer
    ./discord.nix                     # discord
    ./fastfetch/fastfetch.nix         # fetch tool
    ./git.nix                         # version control
    ./gtk.nix
    ./kitty.nix                       # terminal
    ./lazygit.nix
    ./nix-search/nix-search.nix       # TUI to search nixpkgs
    ./nvim.nix                        # neovim editor
    ./scripts/scripts.nix 
    ./rofi/rofi.nix                   # launcher
    ./ssh.nix                         # ssh config
    ./zsh  
    ./swaylock.nix                    # lock screen
    ./swayosd.nix                     # brightness / volume wiget
    ./swaync/swaync.nix               # notification deamonk
    ./waybar/default.nix
    ./waypaper.nix
  ];
}
