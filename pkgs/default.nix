# custom packages, one file (or folder with default.nix) per package,
# registered here.
#
# Exposed by flake.nix via overlays.default:
#   pkgs.anyr inside any host module (homeConfigurations pkgs is extended
#   with self.overlays.default)
#
# pkgs/livescore-cli/ and pkgs/metatron/ are unwired on purpose —
# see the comments in those files.
{
  pkgs,
  anytype-src,
}:

{
  # `src` is the anytype-src flake input (flake.lock pins rev+hash);
  # see the package file for how it's used.
  anyr = pkgs.callPackage ./anyr {
    src = anytype-src;
  };
}
