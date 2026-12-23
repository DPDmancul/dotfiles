# Bash

```nix modules/home/shell/bash.nix
{ config, nixosConfig, pkgs, lib, ... }:
{
  programs.bash = {
    enable = nixosConfig.programs.bash.enable;
    initExtra = ''
      <<<modules/home/shell/bash-init>>>
    '';
    <<<modules/home/shell/bash-config>>>
  };
}
```

## Completion

```nix "modules/home/shell/bash-config" +=
enableCompletion = true;
```

## History

Ignore both duplicates and space-starting commands

```nix "modules/home/shell/bash-config" +=
historyControl = ["ignoreboth"];
```

## Prompt

### Welcome prompot

Print a greeting message when shell is started, reporting 

- User and hostname
- Kernel version
- OS and distribution

```bash "modules/home/shell/bash-init" +=
printf "\033[0;32m%s \033[0;33m%s \033[0;36m%s\033[0m" "$USER@$(uname -n)" "$(uname -srm)" "$(uname -o) $(cat /etc/os-release | grep PRETTY | sed 's/PRETTY_NAME="\(.*\)"/\1/')"
```

