# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:
{
  networking.interfaces.enp4s0.wakeOnLan.enable = true;
  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  services = {
      ollama = {
        enable = true;
        package = pkgs.ollama-cuda;
        host = "0.0.0.0";
        environmentVariables = {
          OLLAMA_CONTEXT_LENGTH = "256000";
        };
      };
      # llama-cpp = {
      #   enable = true;
      #   package = pkgs.llama-cpp-cuda;
      #   settings = {
      #     hf-repo = "unsloth/Muse-Glimmer-1.5-30B-GGUF:UD-IQ4_XS";
      #     flash-attn "on";
      #     fit = "on";
      #   };
      # };
  };


  nixpkgs.config.allowUnfreePackages = [
    "nvidia-x11"
    "nvidia-settings"
  ];

  environment.systemPackages = with pkgs; [
    ethtool
  ];

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
}
