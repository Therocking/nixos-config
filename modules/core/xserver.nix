{ ... }:
{
 services.xserver = {
   enable = true;
   windowManager.qtile.enable = true;
 };

  #services.xserver = {
    #enable = true;
    #windowManager.qtile.enable = true;
  #};

  #services = {
   #greetd.enable = true;
   
    #xserver = {
     #enable = true;
     #xkb.layout = "us";

     #windowManager.qtile = {
       #enable = true;
       #extraPackages = python3Packages: with python3Packages; [ qtile-extras ];
     #};
    #};

   #displayManager.gdm.enable = true;
   #displayManager.autoLogin = {
      #enable = true;
      #user = "${username}";
    #};
    #libinput = {
      #enable = true;
    #};
  #};
  # To prevent getting stuck at shutdown
  #systemd.settings.Manager.DefaultTimeoutStopSec = "10s";
}
