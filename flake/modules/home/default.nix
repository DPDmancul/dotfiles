{ config, pkgs, lib, user, dotfiles, assets, ... }:
{
  imports = [
    ./kitty.nix
    ./fish.nix
    ./brush.nix
    ./fzf.nix
    ./bat.nix
    ./zoxide.nix
    ./nvim
    ./i3
    ./theme.nix
    ./firefox.nix
    ./xdg.nix
    ./git.nix
    ./ssh.nix
    ./gpg.nix
    ./canaries.nix
    ./packages
  ];

  home.username = user;
  home.homeDirectory = "/home/${config.home.username}";
  xsession.numlock.enable = true;
  home.packages = [
    (pkgs.writeShellScriptBin "dots" ''
      cd "${dotfiles}"
      nix-shell --run "make $*"
    '')
  ];
  home.sessionVariables.SOPS_AGE_KEY_CMD = "sudo cat /var/lib/sops-nix/key.txt";
  home.stateVersion = "22.05";
}
