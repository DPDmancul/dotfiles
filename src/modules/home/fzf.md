# fzf

Fuzzy finder

```nix modules/home/fzf.nix
{ config, pkgs, lib, ... }:
{
  programs = {
    fd.enable = true;
    lsd.enable = true;
    fzf = {
      enable = true;

      defaultCommand = "fd";

      # CTRL-T
      fileWidget = {
        command = "fd --type f";
        options = [
          "--preview '${pkgs.fzf-preview}/bin/fzf-preview {}'" # TODO images
        ];
      };

      # ALT-C
      changeDirWidget = {
        command = "fd --type d";
        options = [
          "--preview 'lsd --tree --color always --icon always --depth 2 {} | head -200'"
        ];
      };
    };
  };
  # jb.nvim light theme
  home.sessionVariables.FZF_DEFAULT_OPTS_FILE = "${pkgs.jb-nvim}/extras/fzf/jb-light.fzfrc";
}
```
