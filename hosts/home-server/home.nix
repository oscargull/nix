{ config, pkgs, ... }:
{
   imports = [
    ./home/mcp
    ./home/services
  ];
  home.stateVersion = "25.11";
  home.packages = with pkgs; [ curl ];
}
