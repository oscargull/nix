{
  description = "Nix configurations for home-server, ai-server and main-pc";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";


    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    anytype-src = {
      url = "github:stevelr/anytype/anyr-v0.5.3";
      flake = false;
    };

    goodreads-mcp-src = {
      url = "github:shreeyachand/goodreads-mcp/v0.1.1";
      flake = false;
    };

    # mcp python SDK, 1.x line — nixpkgs' mcp is 2.x (FastMCP removed),
    # goodreads-mcp still needs the 1.x API
    mcp1-src = {
      url = "github:modelcontextprotocol/python-sdk/v1.30.0";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";
    in
    {

      #-------- Full NixOS systems 
      # build with:
      #   sudo nixos-rebuild switch --flake .#home-server
      #   sudo nixos-rebuild switch --flake .#ai-server
      nixosConfigurations = {
        home-server = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/home-server/configuration.nix
          ];
        };

        ai-server = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/ai-server/configuration.nix
          ];
        };
      };
      #------------ home-manager systems
      # build with: 
      #   home-manager switch --flake .#og@main-pc
      homeConfigurations = {
        "og@main-pc" = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system}.extend self.overlays.default;
          # pkgs = nixpkgs.legacyPackages.${system};
          modules = [
            ./hosts/main-pc/home.nix
          ];
        };
      };

      # templates for dev shells, build with:
      #   nix develop .#python
      #   nix develop .#rust
      templates = {
        python = {
          path = ./templates/python;
          description = "Python dev shell";
        };
        rust = {
          path = ./templates/rust;
          description = "Rust dev shell";
        };
      };

      # packages.${system} = import ./pkgs {
      #  pkgs = nixpkgs.legacyPackages.${system};
      #  inherit (inputs) anytype-src goodreads-mcp-src mcp1-src;
      #};

      overlays.default =
        final: prev:
        import ./pkgs {
          pkgs = final;
          inherit (inputs) anytype-src goodreads-mcp-src mcp1-src;
        };
    };
}
