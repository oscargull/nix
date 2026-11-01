# tailscale
# import on the hosts that join the tailnet
{ ... }:

{
  services.tailscale = {
    enable = true;
    openFirewall = true;
  };
}
