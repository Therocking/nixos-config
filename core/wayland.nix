
{ config, pkgs, ... }:
{
  # Hyprland from nixpkgs
  programs.hyprland.enable = true;

  # Portals for Wayland apps (screencast, pickers, etc.)
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    configPackages = [ pkgs.hyprland ]; # provides desktop hint
  };

  # Make sure we look like a Hyprland Wayland session
  environment.sessionVariables = {
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
  };

  # DBus (required for portals/notifications)
  services.dbus.enable = true;

  # Lightweight login straight into Hyprland
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd Hyprland";
      user = "greeter";
    };
  };

  services.getty.autologinUser = "therocking";

  # Optional: a few base tools (purely minimal)
  environment.systemPackages = with pkgs; [
    wl-clipboard grim slurp swappy libnotify
  ];
}
