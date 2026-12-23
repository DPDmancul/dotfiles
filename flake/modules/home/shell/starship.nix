{ config, pkgs, lib, ... }:
{
  programs.starship = {
    enable = true;
    settings = {
      format = "╭─$all╰─$jobs$shell$character";
      right_format = "$status";
      directory.home_symbol = "🏠"; # Nerd font variant: 
      status = {
        disabled = false;
        map_symbol = true;
      };
      shell = {
        disabled = false;
        style = "bold cyan";
        bash_indicator = "";
        zsh_indicator = "";
        fish_indicator = "󰈺";
        nu_indicator = "󰟆";
        powershell_indicator = "󰨊";
      };
    };
  };
}
