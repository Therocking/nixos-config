{ pkgs, ... }:
{
  services = {
    gvfs.enable = true;

    greetd = {
	  enable = true;
	  #vt = 1; # tty1
	  settings = {
	    default_session = {
	      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd sway";
	      user = "greeter";
	    };
   };
   };

   jenkins.enable = true;

    blueman.enable = true;   

    gnome = {
      tinysparql.enable = true;
      gnome-keyring.enable = true;
    };

    dbus.enable = true;
    fstrim.enable = true;

    # needed for GNOME services outside of GNOME Desktop
    dbus.packages = with pkgs; [
      gcr
      gnome-settings-daemon
    ];

    logind.settings.Login = {
      # don’t shutdown when power button is short-pressed
      HandlePowerKey = "ignore";
    };
  };
}
