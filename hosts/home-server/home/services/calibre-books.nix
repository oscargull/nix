{ config, pkgs, lib, ... }:
{
  systemd.user.services.calibre-books = {
    Unit = {
      Description = "Calibre Books Share";
      After = [ "network.target" ];
    };

    Service = {
      Type = "simple";

      Environment = "PATH=${lib.makeBinPath (with pkgs; [
        calibre
      ])}";

      ExecStart = "${pkgs.calibre}/bin/calibre-server --port 8079 /mnt/external_usb/Library/Books";

      Restart = "always";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
