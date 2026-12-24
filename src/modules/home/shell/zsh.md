# Zsh

```nix modules/home/shell/zsh.nix
{ config, nixosConfig, pkgs, lib, ... }:
{
  programs.zsh = {
    enable = nixosConfig.programs.zsh.enable;
    dotDir = "${config.xdg.configHome}/zsh";
    setOptions = [
      <<<modules/home/shell/zsh-options>>>
    ];
    initContent = ''
      <<<modules/home/shell/zsh-init>>>
    '';
    <<<modules/home/shell/zsh-config>>>
  };
}
```

```nix "modules/home/shell/zsh-config" +=
autocd = true; # cd if command is a folder
autosuggestion.enable = true;
fastSyntaxHighlighting.enable = true;
```

```nix "modules/home/shell/zsh-options" +=
"INTERACTIVE_COMMENTS"
"NO_BEEP"
```

## Completion

```nix "modules/home/shell/zsh-config" +=
enableCompletion = true;
```

Case insensitive match
```zsh "modules/home/shell/zsh-init" +=
zstyle ':completion:*' matcher-list "" 'm:{a-zA-Z}={A-Za-z}'
```

Display as an interactive menu

```zsh "modules/home/shell/zsh-init" +=
zstyle ':completion:*' menu select
```

Display additional information about the candidates
```zsh "modules/home/shell/zsh-init" +=
zstyle ':completion:*' verbose yes
```

Group candidates by category (commands, aliases, ...)
```zsh "modules/home/shell/zsh-init" +=
zstyle ':completion:*' group-name ""
```

## History


```nix "modules/home/shell/zsh-config" +=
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
```

```nix "modules/home/shell/zsh-options" +=
"HIST_REDUCE_BLANKS"
```

## Vi mode

Use the same movements of vi, vim and neovim.
The `esc` timeout is reduced to 0.05 s

```nix "modules/home/shell/zsh-config" +=
defaultKeymap = "viins";
localVariables.KEYTIMEOUT = 5;
```

Enable `alt + .` also in vi mode

```zsh "modules/home/shell/zsh-init" +=
bindkey -M viins '\e.' insert-last-word
```

## Prompt

### Welcome prompt

Print a greeting message when shell is started, reporting 

- User and hostname
- Kernel version
- OS and distribution

```zsh "modules/home/shell/zsh-init" +=
printf "\033[0;32m%s \033[0;33m%s \033[0;36m%s\033[0m\n" "$USER@$(uname -n)" "$(uname -srm)" "$(uname -o) $(cat /etc/os-release | grep PRETTY | sed 's/PRETTY_NAME="\(.*\)"/\1/')"
```

