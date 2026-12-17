{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    # terminals and system monitors
    alacritty
    btop
    cava
    fastfetch
    htop
    inxi
    kitty
    ncdu

    # files, text and documents
    dialog
    dos2unix
    exiftool
    fzf
    glow
    lsd
    paps
    pdftk
    pinfo
    pup
    pwgen
    ranger
    ripgrep
    rsync
    symlinks
    time
    tree
    w3m
    xclip
    xdotool
    xev
    yad

    # development
    awscli2
    codex
    godot
    grok-build
    jetbrains.idea
    lazydocker
    lazygit
    lazysql
    lrzsz
    minicom
    mistral-vibe
    nixd
    powershell
    python312Packages.pyqt6
    qtcreator
    sublime4
    t3code
    texliveFull
    texstudio

    # network and security
    burpsuite
    gobuster
    hashcat
    john
    mkcert
    netcat-gnu
    nikto
    nmap
    sherlock
    whatweb
    whois

    # mail, chat and browsers
    brave
    firefox
    halloy
    ladybird
    (lib.lowPrio mutt) # collides with neomutt
    neomutt
    teams-for-linux
    thunderbird
    tor-browser
    ungoogled-chromium

    # audio and video
    audacity
    gallery-dl
    haruna
    kdePackages.elisa
    kdePackages.kdenlive
    kodi-wayland
    mplayer
    mpv
    pavucontrol
    picard
    smplayer
    spotube
    trackma-qt
    yt-dlp

    # graphics and diagrams
    blender
    darktable
    dia
    drawio
    gimp
    inkscape
    qimgv

    # desktop and productivity
    calibre
    gnome-system-monitor
    joplin
    joplin-desktop
    kdePackages.ark
    kdePackages.dolphin
    kdePackages.filelight
    kdePackages.kate
    kdePackages.okular
    krename
    projectlibre
    qalculate-gtk
    rssguard

    # downloads and games
    chocolate-doom
    nicotine-plus
    qbittorrent
    retroarch
    torcs

    # from pkgs/, through the overlay
    anthropic-proxy
    anyr
    goodreads-mcp
    grimmory-mcp
  ];
}
