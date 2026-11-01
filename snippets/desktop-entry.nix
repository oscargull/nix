# wrap a command in a .desktop launcher

# writeShellApplication is only needed when the command isn't already a
# nix package — for pkgs.foo, drop it and use exec = "${pkgs.foo}/bin/foo";
{ config, pkgs, ... }:

let
  mypkg = pkgs.writeShellApplication {
    name = "mypkg";
    runtimeInputs = [ pkgs.hello ]; # PATH for the wrapped command only
    text = ''
      exec hello "$@"
    '';
  };
in
{
  home.packages = [ mypkg ];

  # home-manager writes ~/.local/share/applications/<name>.desktop
  xdg.desktopEntries = {
    mypkg = {
      name = "MyPkg";
      genericName = "Short description";
      comment = "Longer description, shown in tooltips.";
      # absolute store path: works regardless of the session PATH.
      exec = "${mypkg}/bin/mypkg";
      icon = "utilities-terminal"; # stock theme icon name, or a path to a png
      categories = [ "Development" ];
      terminal = true; # run inside a terminal window (false for gui apps)
      settings.Keywords = "mypkg;launcher;";
    };

  };
}
