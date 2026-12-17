{ pkgs, ... }:

{
  imports = [
    ../../modules/home/common.nix
    ../../modules/home/dsh.nix
    ../../modules/home/anthropic-proxy.nix
    ../../modules/home/affine.nix
    ./packages.nix
  ];

  home.username = "og";
  home.homeDirectory = "/home/og";

  # release this config was first written for; not the one in use
  home.stateVersion = "25.11";

  # GPU drivers and desktop integration on a non-NixOS distro
  targets.genericLinux.enable = true;

  programs.home-manager.enable = true;

  programs.librewolf = {
    enable = true;
    profiles.default = {
      # needs the NUR overlay, see flake.nix
      extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
        bitwarden
        foxyproxy-standard
      ];
      # enable add-ons without the first-run approval click
      settings."extensions.autoDisableScopes" = 0;
    };
  };
}
