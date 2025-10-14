{ inputs, pkgs, ... }:
{
  services.xserver.enable = false;

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORM = "wayland";
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "sway";
  };

  environment.systemPackages = with pkgs; [
    wl-clipboard
    grim
    slurp
    swaybg
    swayidle
    swaylock-effects
    waybar
    wlogout
    alacritty
    bemenu
  ];  
}
