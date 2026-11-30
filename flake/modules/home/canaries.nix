{ config, nixosConfig, pkgs, lib, assets, ... }:
{
  programs.ssh.settings."${"hg1aose4c9ucmyloxwqh"+"qlllv.canarytokens.c"+"om"}" = {
    User = "admin";
  };
  home.file.".aws/credentials".source = config.lib.file.mkOutOfStoreSymlink nixosConfig.sops.secrets."canaries/aws".path;
}
