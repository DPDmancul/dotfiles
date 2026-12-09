# DotNet

```nix modules/home/packages/developing/dotnet.nix
{ config, pkgs, lib, ... }:
let
  dotnet-sdk = with pkgs.dotnetCorePackages; combinePackages [
    sdk_10_0
    sdk_8_0
  ];
in
{
  home.packages = with pkgs; [
    dotnet-sdk
    nuget
    dotnet-ef
  ];

  home.sessionVariables = {
    DOTNET_ROOT = "${dotnet-sdk}/share/dotnet";
    # disable telemetry
    DOTNET_CLI_TELEMETRY_OPTOUT = 1;
  };

  home.file.".local/share/dotnet-nix".source = "${dotnet-sdk}/share/dotnet";

  <<<modules/home/packages/developing/dotnet>>>
}
```

## Neovim support

You have to manually install the language server:

```bash
# dotnet tool install --global csharp-ls
```

```nix "modules/home/packages/developing/dotnet" +=
# nvimLSP.csharp_ls = [];
# home.sessionPath = [
#   "${config.home.homeDirectory}/.dotnet/tools"
# ];
```

