{ pkgs, ... }:
{
  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [
      waybar
      swaybg
      swayidle
      swaylock-effects
      grim
      slurp
    ]; 
  };

  environment.etc."nixos/wallpapers/wallpaper.jpg".source = ../../../wallpapers/otherWallpaper/gruvbox/astronaut.jpg;

  environment.etc."sway/config".source = ./config;
}

