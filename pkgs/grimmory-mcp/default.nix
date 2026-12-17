# grimmory-mcp: MCP server for Grimmory book management (stdio transport;
# the MCP client supplies GRIMMORY_URL / GRIMMORY_EMAIL / GRIMMORY_PASSWORD).
#
# `src` is the grimmory-mcp-src flake input (flake.lock pins rev+hash);
# version comes from package.json, mirroring the anyr/Cargo.toml pattern.
# bun2nix (the pkgs attr) comes via its overlay, see flake.nix.
# bun.nix is generated from the frozen bun.lock: nix run
# github:nix-community/bun2nix -- -o bun.nix (in the source tree)
{ lib, bun2nix, src }:

let
  pkg = lib.importJSON "${src}/package.json";
in
bun2nix.mkDerivation {
  pname = "grimmory-mcp";
  version = "${pkg.version}-${src.shortRev or "dirty"}";
  inherit src;

  bunDeps = bun2nix.fetchBunDeps {
    bunNix = ./bun.nix;
  };

  # bun compiles the TS entrypoint directly; no tsc step
  module = "src/index.ts";

  meta = {
    description = pkg.description;
    homepage = pkg.homepage;
    # the LICENSE file is GPL-3.0 (package.json claims MIT); the file wins
    license = lib.licenses.gpl3Only;
    mainProgram = "grimmory-mcp";
    platforms = lib.platforms.unix;
  };
}
