{ config, nixosConfig, pkgs, lib, ... }:
{
  programs.zsh = {
    enable = nixosConfig.programs.zsh.enable;
    dotDir = "${config.xdg.configHome}/zsh";
    setOptions = [
      "INTERACTIVE_COMMENTS"
      "NO_BEEP"
      "HIST_REDUCE_BLANKS"
    ];
    initContent = ''
      zstyle ':completion:*' matcher-list "" 'm:{a-zA-Z}={A-Za-z}'
      zstyle ':completion:*' menu select
      zstyle ':completion:*' verbose yes
      zstyle ':completion:*' group-name ""
      bindkey -M viins '\e.' insert-last-word
      printf "\033[0;32m%s \033[0;33m%s \033[0;36m%s\033[0m\n" "$USER@$(uname -n)" "$(uname -srm)" "$(uname -o) $(cat /etc/os-release | grep PRETTY | sed 's/PRETTY_NAME="\(.*\)"/\1/')"
    '';
    autocd = true; # cd if command is a folder
    autosuggestion.enable = true;
    fastSyntaxHighlighting.enable = true;
    enableCompletion = true;
    history = {
      append = true;
      ignoreDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
    };
    historySubstringSearch = {
      enable = true;
      searchUpKey = "$terminfo[kcuu1]";
      searchDownKey = "$terminfo[kcud1]";
    };
    defaultKeymap = "viins";
    localVariables.KEYTIMEOUT = 5;
  };
}
