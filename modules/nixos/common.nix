# shared NixOS settings imported by every NixOS host
#
{ pkgs, ... }:

{
  # flakes everywhere
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
