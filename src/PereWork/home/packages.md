# User packages

```nix PereWork/home/packages.nix
{ config, pkgs, lib, modules, ... }:
{
  imports = [
    /${modules}/home/xdg.nix
    /${modules}/home/packages/developing/dotnet.nix
    /${modules}/home/packages/developing/rider.nix
    /${modules}/home/packages/developing/node.nix
    /${modules}/home/packages/developing/php.nix
    /${modules}/home/packages/developing/phpstorm.nix
    /${modules}/home/packages/developing/rust.nix
    /${modules}/home/packages/developing/go.nix
    /${modules}/home/packages/developing/haskell.nix
  ];

  home.packages = with pkgs; let
    openvpn_legacy = openvpn.override { openssl = openssl_legacy; };
  in
  [
    openvpn
    (writeScriptBin "openvpn_legacy" ''${openvpn_legacy}/bin/openvpn "$@"'')
    remmina
    postgresql # TODO install only client
    # unfree.redisinsight
    unfree.drawio
    unfree.postman
    bruno
    wireshark
    <<<PereWork/home/packages-packages>>>
  ];

  <<<PereWork/home/packages>>>
}
```

## Global Protect VPN client

```nix "PereWork/home/packages-packages" +=
openconnect
gpclient
```

```nix "PereWork/home/packages" +=
xdg.mimeApps.defaultApplications."x-scheme-handler/globalprotectcallback" = [ "gpgui.desktop" ];
```
