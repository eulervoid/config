{ ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;

    signing = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPrAsylfsskRpp/VpzZW+kEDGUMTWnIzbaLZbE7lbijl";
      signByDefault = true;
    };

    settings = {
      user.name = "Joshua Peschke";
      user.email = "joshua.peschke@gmail.com";
      init.defaultBranch = "main";
      gpg.format = "ssh";
      gpg.ssh.program = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
      push.default = "simple";
      push.autoSetupRemote = true;
      rebase.updateRefs = true;
    };
  };
}
