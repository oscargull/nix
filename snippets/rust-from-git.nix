# buildRustPackage skeletons
# test standalone:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./rust-go-from-git.nix {}'
{ lib, rustPlatform, fetchFromGitHub }:

let
  rust-pkg = rustPlatform.buildRustPackage rec {
    pname = "rust-thing";
    version = "1.0.0";

    src = fetchFromGitHub {
      owner = "someone";
      repo = "rust-thing";
      rev = "v${version}";
      hash = lib.fakeHash;
    };

    cargoHash = lib.fakeHash; 
  };

in
rust-pkg 
