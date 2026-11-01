# appimageTools.wrapAppImage skeleton
# test standalone:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./appimage.nix {}'
#
# paste into pkgs/default.nix as:
#   mypkg = pkgs.callPackage ./appimage.nix { };
#
{ pkgs, ... }:

let
  mypkg = pkgs.appimageTools.wrapAppImage {
    pname = "mypkg";
    version = "1.2.3";

    src = pkgs.fetchurl {
      url = "https://github.com/OWNER/mypkg/releases/download/v1.2.3/MYPKG-1.2.3-x86_64.AppImage"; # TODO smart url
      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # get hash first
    };

    # most appimages need a few libs; uncomment and extend as the
    # app's error messages demand, e.g.
    # extraPkgs = [ pkgs.gtk3 ];
    extraPkgs = [ ];
  };
in
mypkg
