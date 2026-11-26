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

    # Include hosts from 1Password SSH bookmarks
    # (ssh:// URLs on the SSH key items)
    includes = [
      "~/.ssh/hosts"
      "~/.ssh/1Password/config"
    ];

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
    };
  };

  # write ssh public keys (managed by 1password)
  home.file = {
    ".ssh/git_key.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPrAsylfsskRpp/VpzZW+kEDGUMTWnIzbaLZbE7lbijl
    '';

    ".ssh/local_key.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICPlqa7Q1fgZVJwbkOJFqhB3dkZxQeq4k3/Cv6mafvn5
    '';
  };
}
