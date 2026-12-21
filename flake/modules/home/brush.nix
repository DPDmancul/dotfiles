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
      printf "\033[0;32m%s \033[0;33m%s \033[0;36m%s\033[0m" "$USER@$(uname -n)" "$(uname -srm)" "$(uname -o) $(cat /etc/os-release | grep PRETTY | sed 's/PRETTY_NAME="\(.*\)"/\1/')"
    '';
    historyControl = ["ignoreboth"];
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
  };
}
