# package an npm project straight from github
# test standalone:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./npm-from-git.nix {}'
{ lib, buildNpmPackage, fetchFromGitHub }:

buildNpmPackage rec {
  pname = "mytool";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "someone";
    repo = "mytool";
    rev = "v${version}";
    hash = lib.fakeHash; # build once
  };

  npmDepsHash = lib.fakeHash; # needs a package-lock.json in the repo

  # dontNpmBuild = true; # if the project has no build step
}
