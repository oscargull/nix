{ pkgs, ... }:

{
  # cli tools
  home.packages = with pkgs; [
    #-Terminals-#
    alacritty
    kitty


    lazysql
    gallery-dl
    #-Agents-#
    codex

    #-Monitors / system info-#
    btop
    htop
    fastfetch
    inxi
    #lsof
    ncdu

    #-Files & text-#
    dialog
    dos2unix
    fzf
    lsd
    tree
    pinfo
    w3m
    ranger
    glow
    ripgrep
    rsync
    pwgen

    #-Docs & dictionaries-#
    pdftk
    exiftool
    paps
    #aspellDicts.es
    #hunspell

    #-Network-#
    #inetutils # ftp + telnet
    #mgtr
    #traceroute
    whois
    mkcert

    #-Mail-#
   
    (lib.lowPrio mutt)   # needs `lib` in the module args to avoid colision with neomutt
    neomutt

    #-Media-#
    cava
    mplayer
    #playerctl --needed by waybar
    yt-dlp

    #-Screenshots & clipboard (wayland/X)-#
    #grim
    #slurp
    #swappy
    #wf-recorder
    #cliphist
    xclip
    xdotool
    xev

    #-Media-#
    trackma 

    #-Security-#
    hashcat

    #-Serial & misc-#
    lrzsz
    minicom
    symlinks
    time
    yad
    dia 
  ];
}
