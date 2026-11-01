# home-server — NixOS
#
# placeholder. copy its current /etc/nixos/configuration.nix content here.
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/common.nix
  ];

  networking.hostName = "home-server";

  # NixOS release this machine was first installed with.
  system.stateVersion = "26.11";

  # placeholder settings 
  # time.timeZone = "Europe/Berlin";
  #
  # users.users.og = {
  #   isNormalUser = true;
  #   extraGroups = [ "wheel" ];
  # };
  #
  # services.openssh.enable = true;
  #
  # environment.systemPackages = with pkgs; [
  #   vim
  # ];
}
