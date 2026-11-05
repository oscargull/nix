{ lib, rustPlatform, protobuf, src }:

let
  cargoToml = lib.importTOML "${src}/Cargo.toml";
in
rustPlatform.buildRustPackage {
  pname = "anyr";
  version = "${cargoToml.workspace.package.version}-${src.shortRev or "dirty"}";
  inherit src;

  cargoLock.lockFile = "${src}/Cargo.lock";

  # It's a Cargo workspace; build only the anyr CLI
  cargoBuildFlags = [ "--package" "anyr" "--bin" "anyr" ];
  doCheck = false;

  nativeBuildInputs = [ protobuf ];
  PROTOC = "${protobuf}/bin/protoc";
  PROTOC_INCLUDE = "${protobuf}/include";

  meta = {
    description = "Anytype CLI tools";
    homepage = "https://github.com/stevelr/anytype";
    license = lib.licenses.asl20;
    mainProgram = "anyr";
  };
}
