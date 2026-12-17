{ pkgs, ... }:
{
  systemd.user.services.anki-headless = {
    description = "Headless Anki for MCP";

    environment = {
      LIBGL_ALWAYS_SOFTWARE = "1";
      QT_QPA_PLATFORM = "offscreen"; # runs without X11
      QTWEBENGINE_DISABLE_SANDBOX = "1";
        QTWEBENGINE_CHROMIUM_FLAGS = "--disable-gpu --disable-software-rasterizer --disable-gpu-compositing --no-sandbox";
    };

    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.anki}/bin/anki";
      Restart = "always";
    };
  };
}
