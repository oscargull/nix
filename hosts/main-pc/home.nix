{ pkgs, ... }:

{
  # me
  home.username = "og";
  home.homeDirectory = "/home/og";

  # Shared home-manager settings live in modules/home/ and are imported
  # below (allowUnfree moved there so other machines can share it).

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.11"; # Please read the comment before changing.

  # GPU on non-NixOS
  # run `sudo .../non-nixos-gpu-setup`
  targets.genericLinux.enable = true;

  imports = [
    ../../modules/home/common.nix
    ../../modules/home/dsh.nix
    ../../modules/home/calibre-books.nix

    ./base.nix
    ./cli.nix
    ./gui.nix
    ./review.nix
    ./local.nix
  ];

  # TODO dotfiles
  home.file = {
  };

  # TODO environment variables
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
