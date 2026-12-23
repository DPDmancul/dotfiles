# Shell

```nix modules/home/shell/default.nix
{ config, pkgs, lib, ... }:
{
  imports = [
    ./bash.nix
    ./fish.nix
    ./starship.nix
  ];

  <<<modules/home/shell>>>
}
```

## Aliases

```nix "modules/home/shell" +=
home.shellAliases = {
  df = "df -h"; # Human-readable sizes
  free = "free -h"; # Human-readable sizes
  gitu = "git add . && git commit && git push";
  nv = "nvim";
  mk = "make";
  lg = "lazygit";
  nix-fish = "nix-shell --run fish";
  mkcd = ''mkdir -p "$argv"; and cd'';
  # cat = "bat";
  dc = "docker compose";
};
```
