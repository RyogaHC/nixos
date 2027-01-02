{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager.enable = true;
  systemd.defaultUnit = "graphical.target";
  programs.kdeconnect.enable = true;

  environment.systemPackages = with pkgs; [
    xournalpp
    opencode-desktop
    musescore
  ];


  services = {
    openssh.enable = true;
    tailscale = {
      enable = true;
      extraSetFlags = [
        "--ssh"
      ];
    };
  };
}
