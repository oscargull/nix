{ config, pkgs, lib, ... }:

{
  systemd.user.services.mcp-anki = {
    Unit = {
      Description = "MCP Anki Server";
      After = [ "network.target" ];
    };

    Service = {
      Type = "simple";
      Environment = "PATH=${pkgs.nodejs}/bin:${pkgs.bash}/bin:/usr/bin:/bin";
      ExecStart = "${pkgs.mcp-proxy}/bin/mcp-proxy --port=4573 --named-server-config /home/admin/mcp/anki-mcp/config.json";
      Restart = "always";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
