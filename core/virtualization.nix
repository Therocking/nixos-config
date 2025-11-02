{ pkgs, username, ... }:
{
  # Add user to libvirtd group
  users.users.${username}.extraGroups = [ "libvirtd" ];

  # Install necessary packages
  environment.systemPackages = with pkgs; [
    virt-manager
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    virtio-win
    win-spice
    adwaita-icon-theme
  ];

#  services.docker = {
#    daemon.settings = {
#      ipv6 = false;
#    };
#  };

  # Manage the virtualisation services
  virtualisation = {
    # Config docker
    docker = {
      enable = true;
      daemon.settings = { ipv6 = false; };
    };
    
    containers.enable = true;
    oci-containers.backend = "docker";

    libvirtd = {
      enable = true;
    };
    spiceUSBRedirection.enable = true;
  };
  services.spice-vdagentd.enable = true;
}
