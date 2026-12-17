{ config, pkgs, lib, ... }:

{
  imports = [
    ./joplin-sync-api.nix
    ./calibre-books.nix
    ./calibre-comics.nix
  ];
}
