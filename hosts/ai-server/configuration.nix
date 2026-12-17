# ai-server: placeholder until the real configuration is brought in
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/common.nix
  ];

  networking.hostName = "ai-server";

  # placeholder
  boot.loader.grub.device = "/dev/sda";

  system.stateVersion = "26.11";
}
