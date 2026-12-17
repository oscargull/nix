{ config, pkgs, lib, ... }:

{
  systemd.user.services.mcp-navidrome = {
    Unit = {
      Description = "MCP Navidrome Server";
      After = [ "network.target" ];
    };

    Service = {
      Type = "simple";
      Environment = "PATH=${pkgs.nodejs}/bin:${pkgs.bash}/bin:/usr/bin:/bin";
      ExecStart = "${pkgs.mcp-proxy}/bin/mcp-proxy --port=5573 --named-server-config /home/admin/mcp/navidrome-mcp/config.json";
      Restart = "always";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
