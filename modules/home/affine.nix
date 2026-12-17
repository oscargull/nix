# AFFiNE desktop app (pkgs/affine, upstream AppImage in an FHS env) and its
# launcher entry. Home Manager turns xdg.desktopEntries into a makeDesktopItem
# package in home.packages (hiPrio), so this entry overrides the plain one
# the package ships and adds the window class Hyprland reports.
{ pkgs, ... }:

{
  home.packages = [ pkgs.affine ];

  xdg.desktopEntries.affine = {
    name = "AFFiNE";
    genericName = "Knowledge workspace";
    comment = "Docs, whiteboards and databases that work together.";
    exec = "affine %U";
    icon = "${pkgs.affine}/share/icons/hicolor/512x512/apps/affine.png";
    categories = [
      "Office"
      "WordProcessor"
      "Presentation"
      "ProjectManagement"
    ];
    mimeType = [ "x-scheme-handler/affine" ];
    # Hyprland reports the window as class "AFFiNE"
    settings = {
      StartupWMClass = "AFFiNE";
      Keywords = "affine;notes;whiteboard;docs;knowledge;workspace;";
    };
  };
}
