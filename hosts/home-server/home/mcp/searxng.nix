{pkgs, lib, ... }:
{
  systemd.user.services.mcp-searxng = {
  	Unit = {
		Description = "MCP SearxNG";
      		After = [ "network.target" ];
    	};
  	Service = {
      		Type = "simple";
      		Environment = "PATH=${pkgs.nodejs}/bin:${pkgs.bash}/bin:/usr/bin:/bin";
      		ExecStart = "${pkgs.mcp-proxy}/bin/mcp-proxy --host=0.0.0.0 --port=4888 --named-server-config /home/admin/mcp/searxng-mcp/config.json";
      		Restart = "always";
    	};

    	Install.WantedBy = [ "default.target" ];
  };
}
