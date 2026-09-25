{ pkgs, ... }:
let
  opIdentityAgent =
    if pkgs.stdenv.hostPlatform.isDarwin then
      ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"''
    else
      "~/.1password/agent.sock";
in
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        identityAgent = opIdentityAgent;
        compression = true;
        serverAliveInterval = 60;
        serverAliveCountMax = 3;
      };
      "github.com" = {
        user = "git";
        identityFile = "~/.ssh/git_key.pub";
      };
      "server3" = {
        user = "ubuntu";
        hostname = "REDACTED_IP";
        identityFile = "~/.ssh/server3_key.pub";
      };
      "server1-hetzner" = {
        user = "root";
        hostname = "REDACTED_IP";
        identityFile = "~/.ssh/server1_hetzner_key.pub";
        forwardAgent = true;
      };
      "server1-aws" = {
        user = "ubuntu";
        hostname = "REDACTED_IP";
        identityFile = "~/.ssh/server1_aws_key.pub";
        forwardAgent = true;
      };
      "server2" = {
        user = "root";
        hostname = "REDACTED_IP";
        identityFile = "~/.ssh/server2_hetzner_key.pub";
        forwardAgent = true;
      };
      "192.168.178.*" = {
        identityFile = "~/.ssh/local_key.pub";
        forwardAgent = true;
      };
    };
  };

  # write ssh public keys (managed by 1password)
  home.file = {
    ".ssh/git_key.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPrAsylfsskRpp/VpzZW+kEDGUMTWnIzbaLZbE7lbijl
    '';

    ".ssh/server4_hetzner_key.pub".text = ''
      ssh-ed25519 REDACTED_KEY
    '';

    ".ssh/server1_hetzner_key.pub".text = ''
      ssh-ed25519 REDACTED_KEY
    '';

    ".ssh/server1_aws_key.pub".text = ''
      ssh-rsa REDACTED_KEY
    '';

    ".ssh/local_key.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICPlqa7Q1fgZVJwbkOJFqhB3dkZxQeq4k3/Cv6mafvn5
    '';

    ".ssh/server3_key.pub".text = ''
      ssh-ed25519 REDACTED_KEY
    '';

    ".ssh/server2_hetzner_key.pub".text = ''
      ssh-ed25519 REDACTED_KEY
    '';
  };
}
