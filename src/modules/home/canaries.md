# Canaries

Get notified if someone uses a canary token found in your computer.

```nix modules/home/canaries.nix
{ config, nixosConfig, pkgs, lib, assets, ... }:
{
  <<<modules/home/canaries>>>
}
```

## SSH host

The string is split, using string concatenation, since I don't want to be notified
each time someone scrapes my config 😉

```nix "modules/home/canaries" +=
programs.ssh.settings."${"hg1aose4c9ucmyloxwqh"+"qlllv.canarytokens.c"+"om"}" = {
  User = "admin";
};
```

## AWS credentials

```nix "modules/system" +=
sops.secrets."canaries/aws" = {
  sopsFile = /${assets}/secrets/canaries.yaml;
  mode = "440";
  group = "users";
};
```

```nix "modules/home/canaries" +=
home.file.".aws/credentials".source = config.lib.file.mkOutOfStoreSymlink nixosConfig.sops.secrets."canaries/aws".path;
```

