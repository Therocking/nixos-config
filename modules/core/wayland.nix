{ inputs, pkgs, username, ... }:
{
  services.xserver.enable = false;

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORM = "wayland";
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "sway";
  };
  
 # services.greetd = {
 #   enable = true;
 #   settings = rec {
 #     initial_session = {
 #       command = "${pkgs.sway}/bin/sway";
 #       user = "therocking";  # cámbialo por tu usuario real
 #     };
 #     default_session = initial_session;
 #   };
 # };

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
