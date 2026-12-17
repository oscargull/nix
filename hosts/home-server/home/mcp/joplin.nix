{ config, pkgs, lib, ... }:
{
  systemd.user.services.mcp-joplin = {
  Unit = {
      Description = "MCP Joplin Server";
      After = [ "network.target" ];
    };

    Service = {
      Type = "simple";
      ExecStart = "${pkgs.mcp-proxy}/bin/mcp-proxy  --port=3573 --named-server-config /home/admin/mcp/joplin-mcp/new-conf.json";

      Restart = "always";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
