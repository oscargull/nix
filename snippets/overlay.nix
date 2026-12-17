# add a package to nixpkgs through an overlay
#   nixpkgs.overlays = [ inputs.self.overlays.default ];
#   home.packages = [ pkgs.mypkg ];
final: prev: {
  mypkg = prev.callPackage ./mypkg.nix { };
}
