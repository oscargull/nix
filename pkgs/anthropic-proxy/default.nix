# anthropic-proxy: translates Anthropic API requests to OpenAI-compatible
# endpoints
{ lib, rustPlatform, src }:

let
  cargoToml = lib.importTOML "${src}/Cargo.toml";
in
rustPlatform.buildRustPackage {
  pname = "anthropic-proxy";
  version = "${cargoToml.package.version}-${src.shortRev or "dirty"}";
  inherit src;

  cargoLock.lockFile = "${src}/Cargo.lock";

  doCheck = false;

  meta = {
    description = cargoToml.package.description;
    homepage = cargoToml.package.repository;
    license = lib.licenses.mit;
    mainProgram = "anthropic-proxy";
  };
}
