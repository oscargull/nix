{ pkgs, ... }:

{
  # migrating pkgs, to be deferred after testing
  home.packages = with pkgs; [
    kdePackages.ark
    kdePackages.filelight
    kdePackages.kate
    kdePackages.okular
    kdePackages.dolphin
    gnome-system-monitor
    qtcreator 
    freerdp
    tor-browser

    #-Editors: verify first
    #emacs-pgtk
    #neovim
    #vim

    firefox 
    librewolf 
    brave 
    ungoogled-chromium

    #games: testing needed
    #heroic
    #lutris

    #python3Packages.jupyterlab 
  ];
}
