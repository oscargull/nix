{ config, pkgs, lib, ... }:
{
  systemd.user.services.calibre-comics = {
    Unit = {
      Description = "Calibre Comics Share";
      After = [ "network.target" ];
    };

    Service = {
      Type = "simple";

      Environment = "PATH=${lib.makeBinPath (with pkgs; [
        calibre
      ])}";

      ExecStart = "${pkgs.calibre}/bin/calibre-server --port 8078 /mnt/external_usb/Library/Comics";

      Restart = "always";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
