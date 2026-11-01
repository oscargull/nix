# ai-server — NixOS
#
# minimal placeholder
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/common.nix
  ];

  networking.hostName = "ai-server";

  # Placeholder boot entry.
  boot.loader.grub.device = "/dev/sda";

  # NixOS release machine was first installed with
  system.stateVersion = "26.11";

  # to replace with real configuration
  #   services.ollama.enable = true;
  #   hardware.nvidia / CUDA bits
}
