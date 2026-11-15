# User-level systemd service that shares the Calibre library over HTTP
# (http://127.0.0.1:8079) via calibre-server. Opt-in: import it from the
# host's home config — only hosts with the library mounted want this.
# Host-specific bits if it ever moves: the library path and the port.
#
# After activation: systemctl --user status calibre-books
# (home-manager enables it into default.target and reloads the user units)
{ lib, pkgs, ... }:

{
  systemd.user.services.calibre-books = {
    Unit = {
      Description = "Calibre Books Share";
      # network.target is a system unit; user units can't order after it,
      # so no After= here — Restart=always covers the boot-race case.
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
