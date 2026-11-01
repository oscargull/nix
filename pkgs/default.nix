# custom packages, one file (or folder with default.nix) per package,
# registered here.
#
# Exposed by flake.nix in two ways:
#   nix build ~/nix#livescore-cli   /  nix run ~/nix#livescore-cli
#   pkgs.livescore-cli inside any host module                (overlays.default)
#
# pkgs/metatron/default.nix is a dev-env scaffold, unwired on purpose —
# see the comments in that file.
{
  pkgs,
  livescore-src,
}:

{
  # `source` is the livescore-src flake input (flake.lock pins rev+hash);
  # see the package file for how it's used.
  livescore-cli = pkgs.callPackage ./livescore-cli {
    source = livescore-src;
  };
}
