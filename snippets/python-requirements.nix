# package a project that only ships a requirements.txt
# pyproject-nix:
# 	- reads requirements.txt
#	- maps pip names to nixpkgs attributes
#	- wraps the entrypoint into an installable and provides the dev shell
# needs the project sources next to this file.
{
  description = "pyproject-nix example";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    pyproject-nix.url = "github:pyproject-nix/pyproject.nix";
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:nix-systems/default";
  };

  outputs = inputs @ { flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      # flake-parts calls perSystem once per entry in this list
      systems = import inputs.systems;

      # pkgs, system are injected by flake-parts for each arch
      perSystem = { pkgs, system, ... }:
        let
          python = pkgs.python3;

          # pyproject-nix reads requirements.txt and auto-maps pip names to nixpkgs attribute names
          project = inputs.pyproject-nix.lib.project.loadRequirementsTxt {
            projectRoot = ./.;
          };

          # validate that the pinned nixpkgs python packages and satisfy the version constraints in requirements.txt
          pythonEnv =
            assert project.validators.validateVersionConstraints { inherit python; } == { };
            python.withPackages (project.renderers.withPackages { inherit python; });
        in
        {
          # dev shell: nix develop
          devShells.default = pkgs.mkShell {
            packages = [ pythonEnv ];
            shellHook = ''
              export PYTHONPATH="$PWD:$PYTHONPATH"
              echo "mypkg dev shell — run: python mypkg.py"
            '';
          };

          # installable package: nix profile install .#
          packages.default = pkgs.stdenv.mkDerivation {
            pname = "MyPkg";
            version = "0.1.0";
            src = ./.;

            nativeBuildInputs = [
              pythonEnv
              pkgs.makeWrapper
            ];

            installPhase = ''
              mkdir -p $out/bin $out/lib

              # copy the entrypoint
              cp mypkg.py $out/bin/mypkg
              chmod +x $out/bin/mypkg

              # copy the library
              cp -r lib $out/

              # wrap so it finds python deps and the lib/ at runtime
              wrapProgram $out/bin/mypkg \
                --prefix PYTHONPATH : "$out" \
                --prefix PYTHONPATH : "$PYTHONPATH" \
                --set PYTHONNOUSERSITE 1
            '';
          };
        };
    };
}
