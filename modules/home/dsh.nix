# DeepSeek Harness (dsh) web UI launcher.
#
{ config, pkgs, ... }:

let
  dsh-web = pkgs.writeShellApplication {
    name = "dsh-web";
    runtimeInputs = [ pkgs.nodejs_22 ]; # pin whatever version dsh currently needs
    text = ''
      exec npx --yes @deepseek-ai/dsh web "$@"
    '';
  };
in
{
  home.packages = [ dsh-web ];

  xdg.desktopEntries = {
    dsh-start = {
      name = "Start DeepSeek Harness";
      genericName = "AI model harness";
      comment = "Starts the DeepSeek Harness web server in the background.";
      exec = "${dsh-web}/bin/dsh-web";
      icon = "applications-internet";
      categories = [
        "Development"
        "WebDevelopment"
      ];
      settings.Keywords = "deepseek;harness;llm;ai;daemon;server;";
    };

    dsh-ui = {
      name = "DeepSeek Harness Web UI";
      genericName = "AI model harness UI";
      comment = "Opens the DeepSeek Harness Web UI in the default browser (harness must already be started).";
      exec = "xdg-open http://127.0.0.1:3080";
      icon = "web-browser";
      categories = [
        "Development"
        "WebDevelopment"
      ];
      settings.Keywords = "deepseek;harness;llm;ai;interface;browser;";
    };
  };

  # always-on daemon variant.
  # swap the desktop entries above for this
  #
  # systemd.user.services.dsh-web = {
  #   Unit = {
  #     Description = "DeepSeek Harness web UI";
  #     After = [ "network.target" ];
  #   };
  #   Service = {
  #     ExecStart = "${dsh-web}/bin/dsh-web";
  #     Restart = "on-failure";
  #     RestartSec = 5;
  #     # NOTE: if DEEPSEEK_API_KEY ever needs to reach the service, load its contents with LoadCredential instead
  #   };
  #   Install.WantedBy = [ "default.target" ];
  # };
}
