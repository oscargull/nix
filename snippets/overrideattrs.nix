# overrideAttrs — bump the version or patch one nixpkgs package without
# forking it. As a pkgs/ entry it looks like this (callPackage supplies
# `somepkg` from nixpkgs, so use the real attribute name there).
#
# Inline variant, no separate file needed:
#   home.packages = [ (pkgs.somepkg.overrideAttrs (old: rec { … })) ];
{ lib, somepkg, fetchFromGitHub }:

somepkg.overrideAttrs (old: rec {
  version = "1.2.3";

  src = fetchFromGitHub {
    owner = "x";
    repo = "somepkg";
    rev = "v${version}";
    hash = lib.fakeHash; # build once, paste the sha256-… from the error
  };

  # patches = [ ./fix.patch ]; # applied to old.src unless src is replaced
})
