{ lib, rustPlatform, fetchFromGitHub, protobuf }:

let
  src = fetchFromGitHub {
    owner = "stevelr";
    repo = "anytype";
    rev = "anyr-v0.5.3";
    hash = "sha256-aLQMF7C7wssWl4rC4YU/bzjyvYbsnYusKPo4RIpY8h0=";
  };

  cargoToml = lib.importTOML "${src}/Cargo.toml";
in
rustPlatform.buildRustPackage {
  pname = "anyr";
  version = cargoToml.workspace.package.version;
  inherit src;

  cargoHash = "sha256-hACJNVXFnWtg/8BScn+8cKLvoyhBbzxiRHbfm0edi4k=";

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
