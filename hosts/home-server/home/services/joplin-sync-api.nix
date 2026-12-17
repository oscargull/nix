{ config, pkgs, lib, ... }:

{
  systemd.user.services.joplin-sync-api = {
    Unit = {
      Description = "Joplin Sync HTTP Trigger";
      After = [ "network.target" ];
    };

    Service = {
      Type = "simple";
 Environment = "PATH=${lib.makeBinPath (with pkgs; [
        bash
        netcat-gnu
        coreutils
        gnugrep
        nodejs
      ])}";
      ExecStart = "/home/admin/services/joplin-cli/sync-new.sh";

      Restart = "always";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
