# placeholder: replace with the output of nixos-generate-config
{ ... }:

{
  fileSystems."/" = {
    device = "/dev/disk/by-label/placeholder";
    fsType = "ext4";
  };
}
