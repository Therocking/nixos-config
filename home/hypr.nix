
{ pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;

    settings = {
      "$mod" = "SUPER";

      monitor = [ ",preferred,auto,1" ];  # auto-detect

      input = {
        kb_layout = "us";
        follow_mouse = 1;
        touchpad = { natural_scroll = true; };
      };

      general = {
        gaps_in = 6;
        gaps_out = 10;
        border_size = 2;
        "col.active_border" = "0xffa6e3a1";
        "col.inactive_border" = "0xff6c7086";
      };

      decoration = {
        rounding = 8;
        blur = { enabled = false; };
      };

      animations = {
        enabled = true;
        bezier = [ "my, 0.05, 0.9, 0.1, 1.05" ];
        animation = [
          "windows, 1, 7, my"
          "windowsOut, 1, 7, default, popin 80%"
          "border, 1, 10, default"
          "fade, 1, 7, default"
          "workspaces, 1, 6, default"
        ];
      };

      # Basic keybinds
      bind = [
        "$mod, RETURN, exec, alacritty"
        "$mod, Q, killactive,"
        "$mod, F, fullscreen, 0"
        "$mod, V, togglefloating,"
        "$mod, E, exec, fuzzel"         # or rofi -show drun if you prefer
        "$mod, SPACE, exec, fuzzel"     # quick launcher
        "$mod, P, pseudo,"              # split toggle

        # Move focus
        "$mod, H, movefocus, l"
        "$mod, J, movefocus, d"
        "$mod, K, movefocus, u"
        "$mod, L, movefocus, r"

        # Switch workspaces
        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"

        # Screenshot (select area)
        # "", Print, exec, grim -g \"$(slurp)\" - | wl-copy
      ];

      # No dbus-update-activation-environment here!
      exec-once = [
        "waybar &"    # comment this out if you truly want ultra-minimal
        "swaync &"    # comment out if unused
      ];
    };
  };

  # Optional: minimal configs for tools used above
  programs.waybar.enable = true;
  services.swaync.enable = true;

  # If you prefer fuzzel launcher
  programs.fuzzel.enable = true;
}
