{ config, pkgs, lib, ... }:

{
  imports = [
    ./joplin.nix
    ./anki.nix
    ./navidrome.nix
    ./searxng.nix
  ];

  home.packages = [ pkgs.mcp-proxy ];

  home.file."mcp/servers.json".text = builtins.toJSON {
    servers = {
      joplin = { url = "http://localhost:3573"; description = "Joplin notes access"; };
      anki = { url = "http://localhost:4573"; description = "Anki access"; };
      navidrome = { url = "http://localhost:4573"; description = "Navidrome music collection access"; };
    };
  };
}
