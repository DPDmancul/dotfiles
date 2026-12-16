{ config, pkgs, lib, ... }:
{
  programs.borgmatic.enable = true;

  programs.borgmatic.backups.home = let
    mntPoint = "/run/media/${config.home.username}/refresh";
  in
  {
    location.excludeHomeManagerSymlinks = true;
    settings = {
      source_directories = [ config.home.homeDirectory ];
      repositories = [ { path = "${mntPoint}/home"; } ];
      exclude_caches = true;
      exclude_patterns = [
        "/home/*/.cache"
        "/home/*/.local/share/Trash"
        "*/.vim*.tmp"
        "*/.npm"
        "*/node_modules"
        "${config.home.homeDirectory}/.cache"
        "${config.home.homeDirectory}/.local/share/docker"
        "${config.home.homeDirectory}/.stack"
        "${config.home.homeDirectory}/.cargo"
        "${config.home.homeDirectory}/.wine"
        "${config.home.homeDirectory}/Torrents"
        "${config.home.homeDirectory}/Desktop/Videos"
        "${config.home.homeDirectory}/Downloads"
      ];
      progress = true;
      statistics = true;
      verbosity = 1;
      keep_daily = 7;
      keep_weekly = 4;
      keep_monthly = 6;
      keep_yearly = 1;
      compression = "zstd";
      commands = [
        # do not execute if destination is unmounted
        {
          before = "repository";
          run = [ "findmnt ${mntPoint} > /dev/null || exit 75" ];
        }
      ];
    };
  };
}
