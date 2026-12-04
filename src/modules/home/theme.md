# Theme

```nix modules/home/theme.nix
{ config, pkgs, lib, inputs, ... }:
{
  imports = [
    <<<modules/home/theme-imports>>>
  ];

  <<<modules/home/theme>>>
}
```

## Qt as GTK

Use GTK theme in Qt apps

```nix "modules/home/theme" +=
qt = {
  enable = true;
  platformTheme.name = "adwaita";
  style.name = "adwaita";
};
```

## Icons

```nix "modules/home/theme" +=
gtk.enable = true;
gtk.iconTheme = {
  name = "Tela";
  package = pkgs.tela-icon-theme;
};
```

Use the same icons in Qt apps

```nix "modules/home/theme" +=
dconf.settings."org/gnome/desktop/interface" = {
  icon-theme = config.gtk.iconTheme.name;
};

home.sessionVariables.XDG_CURRENT_DESKTOP = "Gnome";
```

## Cursors

```nix "modules/home/theme" +=
home.pointerCursor = {
  enable = true;
  name = "Bibata-Modern-Classic";
  package = pkgs.bibata-cursors;
  size = 24;
  gtk.enable = true;
  x11.enable = true;
};
```

## Window borders

Remove ugly borders from GTK apps

```nix "modules/home/theme" +=
xdg.configFile."gtk-4.0/gtk.css".text = ''
  window {
    padding: 0;
    box-shadow: none;
  }
'';
xdg.configFile."gtk-3.0/gtk.css".text = ''
  decoration {
    padding: 0;
  }
'';
```

## Window buttons

Hide window buttons

```nix "modules/home/theme" +=
dconf.settings."org/gnome/desktop/wm/preferences".button-layout = "";
xdg.configFile."gtk-3.0/settings.ini".text = ''
   gtk-decoration-layout=:menu
'';
xdg.configFile."gtk-4.0/settings.ini".text = ''
   gtk-decoration-layout=:menu
'';
```

## Background

Use random backgrounds with feh

```nix "flake-inputs" +=
feh-random-background = {
  url = github:KoviRobi/feh-random-background/80bc3616bb8fc87225d1447431555230a4bf3b12;
  flake = false;
};
wallpapers = {
  url = gitlab:DPDmancul/dotfiles-wallpapers;
  flake = false;
};
```

```nix "modules/home/theme-imports" +=
(inputs.feh-random-background + /home-manager-service.nix)
```

```nix "modules/home/theme" +=
services.feh-random-background = {
  enable = true;
  imageDirectory = "${inputs.wallpapers}";
  interval = "1m";
};
```

restart the service on monitor config change

```nix "modules/home/theme" +=
programs.autorandr = {
  enable = true;
  hooks.postswitch = {
    "reload-background" = "systemctl --user start feh-random-background --no-block";
  };
};
```

