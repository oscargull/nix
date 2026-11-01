# docker 
# import on the NixOS hosts that run containers
{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  environment.systemPackages = [ pkgs.docker-compose ];
}
