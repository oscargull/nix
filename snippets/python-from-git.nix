# package a python application from github

# use python3Packages.buildPythonPackage instead for a library, not a cli
# test standalone:
#   nix-build -E 'with import <nixpkgs> {}; callPackage ./python-from-git.nix {}'
{ lib, python3Packages, fetchFromGitHub }:

python3Packages.buildPythonApplication rec {
  pname = "mytool";
  version = "0.3.0";

  pyproject = true;

  src = fetchFromGitHub {
    owner = "someone";
    repo = "mytool";
    rev = "v${version}";
    hash = lib.fakeHash; 
  };

  build-system = with python3Packages; [
    setuptools 
  ];

  dependencies = with python3Packages; [
    requests
    click
  ];
}

# for a requirements.txt project see python-requirements.nix
