# for hosts that join the tailnet
{ ... }:

{
  services.tailscale = {
    enable = true;
    openFirewall = true;
  };
}
