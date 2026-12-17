# Anthropic API -> Mistral, through an OpenAI-compatible proxy.
# The upstream key lives encrypted in secrets/secrets.yaml (age, see
# .sops.yaml); sops-nix decrypts it at activation and renders the
# EnvironmentFile below — the key never appears in the Nix store.
{ config, pkgs, ... }:

{
  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = ../../secrets/secrets.yaml;

    secrets.mistral_api_key = { };

    # rendered at activation to $XDG_RUNTIME_DIR (mode 0400)
    templates."anthropic-proxy.env".content = ''
      UPSTREAM_BASE_URL=https://api.mistral.ai/v1
      UPSTREAM_API_KEY=${config.sops.placeholder.mistral_api_key}
      RUST_LOG=debug
    '';
  };

  systemd.user.services.anthropic-proxy = {
    Unit = {
      Description = "Anthropic to OpenAI Proxy Service for Mistral";
      After = [ "sops-nix.service" ];
      Requires = [ "sops-nix.service" ];
    };

    Service = {
      Type = "simple";
      EnvironmentFile = config.sops.templates."anthropic-proxy.env".path;
      ExecStart = "${pkgs.anthropic-proxy}/bin/anthropic-proxy --bind 127.0.0.1 --port 3775";
      Restart = "on-failure";
      RestartSec = 2;
    };

    Install.WantedBy = [ "default.target" ];
  };
}
