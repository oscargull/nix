{
  description = "Nix configurations for home-server, ai-server and main-pc";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # rycee.firefox-addons for programs.librewolf profiles extensions
    nur.url = "github:nix-community/NUR";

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

    # no tags/releases yet, so pinned to the main-branch head commit
    grimmory-mcp-src = {
      url = "github:bannert1337/grimmory-mcp/e2f7887c17d0cef79fb302a6ff35dfa914484b15";
      flake = false;
    };

    # bun packaging lib (mkDerivation + fetchBunDeps) for pkgs/grimmory-mcp
    bun2nix = {
      url = "github:nix-community/bun2nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    anthropic-proxy-src = {
      url = "github:m0n0x41d/anthropic-proxy-rs/v1.2.0";
      flake = false;
    };

    # secrets management (age-encrypted secrets/secrets.yaml) for
    # modules/home/anthropic-proxy.nix
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, bun2nix, nur, sops-nix, ... }@inputs:
    let
      system = "x86_64-linux";
    in
    {
      # sudo nixos-rebuild switch --flake .#<host>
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

      # home-manager switch --flake .#og@main-pc
      homeConfigurations = {
        "og@main-pc" = home-manager.lib.homeManagerConfiguration {
          # bun2nix overlay adds pkgs.bun2nix (used by pkgs/grimmory-mcp)
          # nur overlay adds pkgs.nur (rycee.firefox-addons for librewolf)
          # sops-nix module decrypts secrets/ (needs the flake input above)
          pkgs = ((nixpkgs.legacyPackages.${system}.extend nur.overlays.default)
            .extend bun2nix.overlays.default).extend self.overlays.default;
          modules = [
            sops-nix.homeManagerModules.sops
            ./hosts/main-pc/home.nix
          ];
        };
      };

      # nix flake init -t .#python (or .#rust)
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

      overlays.default =
        final: prev:
        import ./pkgs {
          pkgs = final;
          inherit (inputs) anytype-src goodreads-mcp-src mcp1-src grimmory-mcp-src anthropic-proxy-src;
        };
    };
}
