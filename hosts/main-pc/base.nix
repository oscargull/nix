{ pkgs, ... }:

{
  # previous nix set, 
  # move to home.nix
  home.packages = with pkgs; [
    thunderbird
    #mistral-vibe
    lazygit
    lazydocker
    pup
    burpsuite
    sherlock
    nmap
    whatweb
    nikto
    netcat-gnu
    gobuster
    john
    nixd
    texliveFull
  ];
}
