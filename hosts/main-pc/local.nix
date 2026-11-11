{ pkgs, ... }:

# locally built  packages to be added here
let
  #
  # ardm = pkgs.appimageTools.wrapAppImage {
  #   pname = "ardm";
  #   version = "1.2.3";
  #   src = pkgs.fetchurl {
  #     url = "https://github.com/OWNER/ardm/releases/download/v1.2.3/ARDM-1.2.3-x86_64.AppImage";
  #     hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  #   };
  # };
in
{
  home.packages = with pkgs; [
    anyr  # from pkgs/anyr via self.overlays.default (anytype-src flake input)
    goodreads-mcp  # from pkgs/goodreads-mcp + pkgs/mcp1 via self.overlays.default
  ];
}
