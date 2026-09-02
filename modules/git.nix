{ pkgs, ... }:
let
  opSshSignPath =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "/Applications/1Password.app/Contents/MacOS/op-ssh-sign"
    else
      "${pkgs._1password-gui}/bin/op-ssh-sign";
in
{
  programs.git = {
    enable = true;
    lfs.enable = true;

    signing = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPrAsylfsskRpp/VpzZW+kEDGUMTWnIzbaLZbE7lbijl";
      signByDefault = true;
      format = null;
    };

    settings = {
      user.name = "Joshua Peschke";
      user.email = "joshua.peschke@gmail.com";
      init.defaultBranch = "main";
      gpg.format = "ssh";
      gpg.ssh.program = opSshSignPath;
      push.default = "simple";
      push.autoSetupRemote = true;
      rebase.updateRefs = true;
    };
  };
}
