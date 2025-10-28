{ inputs, pkgs, ... }:
let
  hyprland-pkgs = inputs.qtile.inputs.nixpkgs.legacyPackages.${pkgs.system};

  # versión “fix” con la policy mínima para CMake
  libvdpau-va-gl-fixed = pkgs.libvdpau-va-gl.overrideAttrs (old: {
    cmakeFlags = (old.cmakeFlags or []) ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
  });
in
{
  hardware = {
   # 
    graphics = {
      enable = true;
      #package = hyprland-pkgs.mesa;
      extraPackages = with pkgs; [
        intel-media-driver
        (vaapiIntel.override { enableHybridCodec = true; })
        vaapiVdpau
        libvdpau-va-gl-fixed
      ];
    };

   # 
   bluetooth = {
     enable = true;
     powerOnBoot = true;

     settings = {
       General = {
         Experimental = true;
         ControllerMode = "bredr";
         FastConnectable = true;
       };

       Policy = {
         AutoEnable = true;
       };
     };
   };

   # 
  };

  hardware.enableRedistributableFirmware = true;
}
