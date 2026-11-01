{
  description = "install a specific old version of a given package package";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-old.url = "github:NixOS/nixpkgs/6ca8e9d5d6f731792d657af600937d41b21270a5"; # <exact commit hash of the old version you want>
  };

  outputs = { self, nixpkgs, nixpkgs-old }:
    let
      system = "x86_64-linux";

      pkgs-old = import nixpkgs-old {
        inherit system;
      };

      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          (final: prev: {
            mypkg-old = pkgs-old.mypkg;        
          })
        ];
      };
    in
    {
      packages.${system}.default = pkgs.mypkg-old;  

    };
}

