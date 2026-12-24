# Starship

Use starship to manage the prompt

```nix modules/home/shell/starship.nix
{ config, pkgs, lib, ... }:
{
  programs.starship = {
    enable = true;
    settings = {
      <<<modules/home/shell/starship-config>>>
    };
  };
}
```

## Prompt format

```nix "modules/home/shell/starship-config" +=
format = "╭─$all╰─$jobs$shell$character";
right_format = "$status";
```

## Directory

Replace `~` with an emoji.

```nix "modules/home/shell/starship-config" +=
directory.home_symbol = "🏠"; # Nerd font variant: 
```

## Show status

Display status of previous failed command with a symbol and a small description

```nix "modules/home/shell/starship-config" +=
status = {
  disabled = false;
  map_symbol = true;
};
```

## Show shell

```nix "modules/home/shell/starship-config" +=
shell = {
  disabled = false;
  style = "bold cyan";
  bash_indicator = "";
  zsh_indicator = "󰬡";
  fish_indicator = "󰈺";
  nu_indicator = "󰟆";
  powershell_indicator = "󰨊";
};
```

## Shell level

TODO
