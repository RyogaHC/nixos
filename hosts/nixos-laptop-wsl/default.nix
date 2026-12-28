{ config, pkgs, ... }:
{
  # boot.binfmt.emulatedSystems = ["i686-linux" "x86_64-linux" "i386-linux" "i486-linux" "i586-linux" "i686-linux"];
  # nix.settings.extra-platforms = ["i686-linux" "x86_64-linux" "i386-linux" "i486-linux" "i586-linux" "i686-linux"];
  networking.hostName = "nixos-laptop-wsl";

  wsl.enable = true;
  wsl.defaultUser = "ryoga";

  wsl.useWindowsDriver = true;
  
  hardware.graphics = {
    enable = true;
  };
}
