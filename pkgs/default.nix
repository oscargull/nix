# custom packages, exposed to every home-manager host through overlays.default
# livescore-cli and metatron are kept here but not registered
{
  pkgs,
  anytype-src,
  goodreads-mcp-src,
  mcp1-src,
  grimmory-mcp-src,
  anthropic-proxy-src,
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

  grimmory-mcp = pkgs.callPackage ./grimmory-mcp {
    src = grimmory-mcp-src;
  };

  anthropic-proxy = pkgs.callPackage ./anthropic-proxy {
    src = anthropic-proxy-src;
  };

  # upstream AppImage wrapped in an FHS env (version + hash pinned in-file)
  affine = pkgs.callPackage ./affine { };

  # nixpkgs' trackma-qt propagates pyqt5, but trackma 0.10.x's Qt UI imports
  # PyQt6 (still unfixed in nixpkgs master), so it dies with
  # "No module named 'PyQt6'". Build with QT enabled and swap pyqt5 -> pyqt6.
  # Plain pkgs.trackma also ships the broken trackma-qt wrapper (postDist
  # never removes it), so hosts install this instead of pkgs.trackma.
  trackma-qt =
    (pkgs.trackma.override { withQT = true; }).overrideAttrs (old: {
      propagatedBuildInputs =
        pkgs.lib.remove pkgs.python3.pkgs.pyqt5 old.propagatedBuildInputs
        ++ [ pkgs.python3.pkgs.pyqt6 ];
    });
}
