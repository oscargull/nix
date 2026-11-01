# NVIDIA — import on GPU hosts

# stub
# driver package, bus IDs and PRIME offload settings are machine-specific.
{ config, ... }:

{
  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.graphics.enable = true;
  # hardware.nvidia = {
  #   package = config.boot.kernelPackages.nvidiaPackages.stable;
  #   prime = {
  #     offload.enable = true;
  #     nvidiaBusId = "PCI:1:0:0";   # from lspci
  #     intelBusId = "PCI:0:2:0";
  #   };
  # };
}
