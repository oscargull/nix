# custom packages, one file (or folder with default.nix) per package,
# registered here.
#
# Exposed by flake.nix via overlays.default:
#   pkgs.anyr, pkgs.goodreads-mcp inside any host module (homeConfigurations
#   pkgs is extended with self.overlays.default)
#
# pkgs/livescore-cli/ and pkgs/metatron/ are unwired on purpose —
# see the comments in those files.
{
  pkgs,
  anytype-src,
  goodreads-mcp-src,
  mcp1-src,
}:

{
  # `src` arguments are flake inputs (flake.lock pins rev+hash);
  # see each package file for how src is used.
  anyr = pkgs.callPackage ./anyr {
    src = anytype-src;
  };

  goodreads-mcp = pkgs.callPackage ./goodreads-mcp {
    src = goodreads-mcp-src;
  };

  mcp1 = pkgs.callPackage ./mcp1 {
    src = mcp1-src;
  };
}
