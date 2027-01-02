{ config, pkgs, ... }:
{
  networking.hostName = "nixos-laptop-wsl";

  wsl.enable = true;
  wsl.defaultUser = "ryoga";

  wsl.useWindowsDriver = true;
  
  hardware.graphics = {
    enable = true;
  };
}
