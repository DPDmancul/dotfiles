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
    initExtra = ''
      <<<modules/home/brush-bash-init>>>
    '';
    <<<modules/home/brush-bash-config>>>
  };
}
```

## Vi mode

Not available yet

## History

Ignore both duplicates and space-starting commands

```nix "modules/home/brush-bash-config" +=
historyControl = ["ignoreboth"];
```

## Aliases

```nix "modules/home/brush-bash-config" +=
shellAliases = {
  df = "df -h"; # Human-readable sizes
  free = "free -h"; # Human-readable sizes
  gitu = "git add . && git commit && git push";
  nv = "nvim";
  mk = "make";
  lg = "lazygit";
  nix-fish = "nix-shell --run fish";
  mkcd = ''mkdir -p "$argv"; and cd'';
  dc = "docker compose";
};
```

## Prompt

### Welcome prompot

Print a greeting message when shell is started, reporting 

- User and hostname
- Kernel version
- OS and distribution

```bash "modules/home/brush-bash-init" +=
printf "\033[0;32m%s \033[0;33m%s \033[0;36m%s\033[0m" "$USER@$(uname -n)" "$(uname -srm)" "$(uname -o) $(cat /etc/os-release | grep PRETTY | sed 's/PRETTY_NAME="\(.*\)"/\1/')"
```

