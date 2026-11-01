{ pkgs, ... }:

{
  # gui tools
  home.packages = with pkgs; [
    #-Audio-#
    audacity
    pavucontrol
    picard
    #strawberry

    #riseup-vpn
    ladybird

    jetbrains.idea

    #-Video-#
    kdePackages.kdenlive
    kodi-wayland # wayland build, plain kodi is X11 only
    mpv
    smplayer
    haruna

    #-Graphics & photos-#
    blender
    darktable
    gimp
    inkscape
    #loupe
    qimgv

    #-Diagrams-#
    drawio
    projectlibre

    #-Games-#
    chocolate-doom
    godot
    retroarch
    torcs

    #-Reading & media libraries-#
    calibre
    joplin
    joplin-desktop
    rssguard

    #-Calc-#
    qalculate-gtk

    #-Terminals-#
    #gnome-terminal

    #-KDE-#
    kdePackages.elisa
    krename

    #-Chat-#
    halloy 

    #-Downloads & P2P-#
    nicotine-plus
    qbittorrent

    #-Other-#
    #realvnc-vnc-viewer --erroring, not needed regardless
    texstudio
    sublime4
    # jupyterlab-desktop rpm/AppImage
  ];
}
