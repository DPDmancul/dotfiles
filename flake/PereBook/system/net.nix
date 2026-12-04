{ config, pkgs, assets, lib, ... }:
{
  sops.secrets."vpn/openvpn-credentials-nordvpn" = {};

  services.openvpn.servers = {
    vpn  = {
      config = ''
        config ${assets}/it238.nordvpn.com.udp.ovpn
        auth-user-pass ${config.sops.secrets."vpn/openvpn-credentials-nordvpn".path}
      '';
      autoStart = false; # TODO fix reconnect after wi-fi drops
    };
  };
}
