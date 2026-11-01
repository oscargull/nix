# buildGoModule skeletons
# test with:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./rust-go-from-git.nix {}'
{ lib, buildGoModule, fetchFromGitHub }:

let

  go-pkg = buildGoModule rec {
    pname = "go-thing";
    version = "0.5.0";

    src = fetchFromGitHub {
      owner = "someone";
      repo = "go-thing";
      rev = "v${version}";
      hash = lib.fakeHash;
    };

    vendorHash = lib.fakeHash;
  };
in
go-pkg 
