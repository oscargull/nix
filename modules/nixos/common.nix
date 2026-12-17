# imported by every NixOS host
{ pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
