# Brush

```nix modules/home/brush.nix
{ config, pkgs, lib, ... }:
{
  imports = [
    ./starship.nix
  ];

  home.packages = with pkgs; [
    brush
  ];

  xdg.configFile."brush/config.toml".source = let
    tomlFormat = pkgs.formats.toml {};
  in tomlFormat.generate "brush-config.toml" {
    ui = {
      syntax-highlighting = true;
    };
    experimental = {
      terminal-shell-integration = true;
    };
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };
}
```
