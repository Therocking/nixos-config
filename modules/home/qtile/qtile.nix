{ pkgs, ... }:
{
  #wayland.windowManager.qtile = {
    #enable = true;
  #};

  home.packages = with pkgs; [
    qtile
    python3Packages.pywlroots
    jq
    pavucontrol
    playerctl
    networkmanagerapplet
  ];

  home.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    QT_QPA_PLATFORM = "wayland";
    GDK_BACKEND = "wayland,x11";
    MOZ_ENABLE_WAYLAND = "1";
  };

  home.stateVersion = "24.05";
}
