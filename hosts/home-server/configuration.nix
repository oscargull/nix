{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./services
    ];

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  # network
  networking = {
    hostName = "nixos";
    interfaces.end0.useDHCP = true;
  };

  networking.networkmanager.enable = true;

 hardware.graphics.enable = true;

  time.timeZone = "Europe/Madrid";

  # ssh
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      PubkeyAuthentication = true;

      # extra non-ETM MAC for clients built on dartssh2
      Macs = lib.mkAfter [ "hmac-sha2-256" ];
    };
  };

  # external disk
  fileSystems."/mnt/external_usb" = {
    device = "/dev/disk/by-uuid/bdc4affd-3cbc-4263-8c8e-0dee1f983dc3";
    fsType = "ext4";
    options = [ "defaults" "nofail" ];
  };

  users.extraGroups.admin = { };

  # users
  users.users.admin = {
    isNormalUser = true;
    description = "Admin User";
    home = "/home/admin";
    createHome = true;
    extraGroups = [ "wheel" "admin" "docker" "video" "render" ];
    hashedPassword = "REDACTED";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.settings.trusted-users = [ "root" "admin" ];

  # docker and tailnet
  virtualisation.docker = { enable = true; };

  services.tailscale.enable = true;

  # packages
  environment.systemPackages = with pkgs; [
    vim
    zip
    unzip
    mkvtoolnix
    p7zip
    ncdu
    libraspberrypi
    wget
    htop
    rrsync
    git
    lazydocker
    python3
    python312
    openssl
    net-tools
    netcat
    netcat-gnu
    home-manager
    samba
    nodejs
    tree
    uv
    xvfb-run
    anki
    waypipe
    mesa
    calibre
    beets
    ffmpeg
    nfs-utils
   ];

  # nfs, with fixed ports so the firewall can allow them
  services.nfs.server.enable = true;
  services.nfs.server.exports = ''
    /mnt/external_usb/Games/roms/ps4 192.168.0.1/24(rw,nohide,insecure,no_subtree_check,async,no_root_squash)
  '';
  services.nfs.server.statdPort = 4000;
  services.nfs.server.mountdPort = 4001;
  services.nfs.server.lockdPort = 4002;

  boot.enableContainers = true;

  containers.openclaw-container = {
    autoStart = true;

    privateNetwork = false;

    bindMounts = {
      "/home/node/.openclaw" = {
        hostPath = "/home/admin/openclaw/config";
        isReadOnly = false;
      };
      "/home/node/.openclaw/workspace" = {
        hostPath = "/home/admin/openclaw/workspace";
        isReadOnly = false;
      };
      "/home/node/projects" = {
        hostPath = "/home/admin/projects";
        isReadOnly = false;
      };
      "/home/node/.ssh" = {
        hostPath = "/home/admin/openclaw/.ssh";
        isReadOnly = false;
      };
      "/home/node/.gitea" = {
        hostPath = "/home/admin/openclaw/.gitea";
        isReadOnly = false;
     };
    };

    config = { config, pkgs, ... }: {
      users.users.node = {
        uid = 1001;
        group = "users";
        isNormalUser = true;
        home = "/home/node";
        createHome = true;
      };

      users.groups.users.gid = 100;

      environment.systemPackages = with pkgs; [
        vim
        htop
        nodejs
        ffmpeg
        git
        python3
        uv
        openssl
        tree
        unzip
        bun
        gcc
        cmake
	gnumake
        net-tools
	bind
      ];

      services.openssh.enable = true;

      networking.firewall.enable = false;

  systemd.services.openclaw-gateway = {
    description = "OpenClaw Gateway";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];

    environment = {
      HOME = "/home/node";
      TERM = "xterm-256color";
      OPENCLAW_GATEWAY_TOKEN = "REDACTED";
    };

    serviceConfig = {
      Type = "simple";
      User = "node";
      Group = "users";
      Environment = "PATH=${lib.makeBinPath (with pkgs; [
        nodejs
      ])}";
      WorkingDirectory = "/home/node";
      ExecStart = "/home/node/.npm-global/bin/openclaw gateway";
      Restart = "always";
      RestartSec = "10s";
    };
  };
    };
  };

  networking.firewall.trustedInterfaces = [ "docker0" "tailscale0" ];

  networking.firewall = {
    allowedTCPPorts = [
      2049 # nfs
      111
      4000
      4001
      4002
      8765 # anki headless
      18789 # openclaw gateway
      8079 # calibre books
      8078 # calibre comics
      4888 # searxng mcp
      9090 # tests
    ];
  };

  system.stateVersion = "26.05";
}
