{ config, pkgs, lib, ... }:

{
  system.activationScripts.joplin-install = lib.stringAfter [ "users" ] ''
    # Check if joplin is already installed
    if [ ! -f /home/admin/services/joplin-cli/.joplin-bin/bin/joplin ]; then
      echo "Installing Joplin CLI for admin user..."
      
      # Create the installation directory
      mkdir -p /home/admin/services/joplin-cli/.joplin-bin
      mkdir -p /home/admin/services/joplin-cli/config/
      
      # Install Joplin using the official method as admin user
      #su - admin -c "
      #  export NPM_CONFIG_PREFIX=/home/admin/services/joplin-cli/.joplin-bin
      #  npm install --loglevel=error -g joplin
      #"

      ${pkgs.su}/bin/su -s ${pkgs.bash}/bin/bash admin -c '
       export HOME=/home/admin
       export NPM_CONFIG_PREFIX=/home/admin/services/joplin-cli/.joplin-bin
       ${pkgs.nodejs}/bin/npm install --loglevel=error -g joplin
    '
    
      
      # Ensure proper ownership (should already be admin:users)
      chown -R admin:users /home/admin/services/joplin-cli
      
      echo "Joplin CLI installed successfully at /home/admin/services/joplin-cli/.joplin-bin"
    else
      echo "Joplin CLI already installed, skipping..."
    fi
  '';

  systemd.user.services.joplin-cli = {
    description = "Joplin Headless Cli Service";

    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    wantedBy = [ "default.target" ];

    environment = {
      XDG_CONFIG_HOME = "/home/admin/services/joplin-cli/config";
    };

    serviceConfig = {
      Type = "simple";
      WorkingDirectory = "/home/admin/services/joplin-cli";

     Environment = "PATH=/run/current-system/sw/bin:/home/admin/services/joplin-cli/.joplin-bin/bin";

      ExecStart = "/home/admin/services/joplin-cli/.joplin-bin/bin/joplin server start";

      Restart = "always";
      RestartSec = "10s";
    };
  };

  system.activationScripts.joplin-enable-lingering = lib.stringAfter [ "users" ] ''
    # Enable lingering so user services start on boot
    if [ ! -f /var/lib/systemd/linger/admin ]; then
      ${pkgs.systemd}/bin/loginctl enable-linger admin
      echo "Enabled lingering for admin user (allows services to run on boot)"
    fi
  '';

    networking.firewall.allowedTCPPorts = [ 41184 ];
}
