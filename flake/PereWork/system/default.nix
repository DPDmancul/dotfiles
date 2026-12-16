{ config, pkgs, inputs, modules, sops, lib, ... }:
{
  imports = with inputs.hardware.nixosModules; [
    common-pc-laptop
    common-pc-laptop-ssd
    # lenovo-thinkpad-p16s-intel-gen3:
    common-cpu-intel#-meteor-lake
    common-gpu-intel#-meteor-lake
  ] ++ [
    /${modules}/system
    ./hardware-configuration.nix
    ./disko.nix
    ./net.nix
    ./users.nix
    ./autorandr.nix
  ];

  hardware.intelgpu.vaapiDriver = "intel-media-driver"; # for intel meteor lake

  virtualisation = {
    # libvirtd.enable = true;
    # virtualbox.host.enable = true;
  };
  services.btrfs.autoScrub.enable = true;
  services.tlp = {
    enable = true;
    pd.enable = true;
  };
  services.tlp.settings = {
    START_CHARGE_THRESH_BAT0 = 45;
    STOP_CHARGE_THRESH_BAT0 = 60;
  };
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };
  networking.hosts = {
    "10.14.201.215" = [ "k8sd-plant-jft-mvlabs.vidim.it" ];
    "192.168.69.2" = [ "k8sd-topbest-imel.i4paintshop.com" "argocd-topbest-imel.i4paintshop.com" "pgad-topbest-imel.i4paintshop.com" ];
    "192.168.3.245" = [ "sg.inplant.live" "sg.inplant.io" ];
  };
  # services.teamviewer.enable = true;
  sops.secrets."ca/PereWork.pem" = {};
  # security.pki.certificateFiles = [ config.sops.secrets."ca/PereWork.pem".path ];
}
