# home-server hardware configuration.
#
# PLACEHOLDER. replace this file with the real one from the machine:
#   sudo nixos-generate-config          # writes /etc/nixos/hardware-configuration.nix
#   sudo cp /etc/nixos/hardware-configuration.nix ~/nix/hosts/home-server/
{ ... }:

{
  fileSystems."/" = {
    device = "/dev/disk/by-label/placeholder";
    fsType = "ext4";
  };
}
