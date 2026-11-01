# How ./pkgs is exposed by flake.nix (reference copy of the real wiring):
#
#   packages.x86_64-linux = import ./pkgs nixpkgs.legacyPackages.x86_64-linux;
#   overlays.default = final: prev: import ./pkgs final;
#
# Use the overlay inside a host module so pkgs.<name> just works:
#
#   nixpkgs.overlays = [ inputs.self.overlays.default ];  # NixOS module
#   home.packages = [ pkgs.shannon ];
#
# main-pc gets the overlay pre-applied in flake.nix (pkgs.extend), so its
# modules can use pkgs.shannon without any extra wiring.
final: prev: {
  # shannon = prev.callPackage ./shannon.nix { };  # real entry lives in pkgs/default.nix
}
