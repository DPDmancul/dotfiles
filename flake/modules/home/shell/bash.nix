{ config, nixosConfig, pkgs, lib, ... }:
{
  programs.bash = {
    enable = nixosConfig.programs.bash.enable;
    enableCompletion = true;
    initExtra = ''
      printf "\033[0;32m%s \033[0;33m%s \033[0;36m%s\033[0m" "$USER@$(uname -n)" "$(uname -srm)" "$(uname -o) $(cat /etc/os-release | grep PRETTY | sed 's/PRETTY_NAME="\(.*\)"/\1/')"
    '';
    historyControl = ["ignoreboth"];
  };
}
