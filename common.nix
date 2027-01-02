{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  time.timeZone = "Asia/Tokyo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ja_JP.UTF-8";
    LC_IDENTIFICATION = "ja_JP.UTF-8";
    LC_MEASUREMENT = "ja_JP.UTF-8";
    LC_MONETARY = "ja_JP.UTF-8";
    LC_NAME = "ja_JP.UTF-8";
    LC_NUMERIC = "ja_JP.UTF-8";
    LC_PAPER = "ja_JP.UTF-8";
    LC_TELEPHONE = "ja_JP.UTF-8";
    LC_TIME = "ja_JP.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users = {
    "ryoga" = {
      isNormalUser = true;
      extraGroups = [ "networkmanager" "wheel" ];
      shell = pkgs.zsh;
    };
    "ryoga-sub" = {
      isNormalUser = true;
      extraGroups = [ "networkmanager" "wheel" ];
      shell = pkgs.zsh;
    };
  };

  nix.settings.experimental-features = ["nix-command" "flakes"];

  environment = {
    sessionVariables = {
      LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib";
    };
  };

  environment.systemPackages = with pkgs; [
    stdenv
    mpv
    vim
    curl
    firefox
    luakit
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
    ];
  };
  programs.zsh.enable = true;
  programs.nh = {
    enable = true;
    clean.enable = true;
    flake = "/etc/nixos";
  };
  programs.steam.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-skk
      fcitx5-gtk
    ];
    fcitx5 = {
      waylandFrontend = true;
      settings = {
        inputMethod = {
          GroupOrder."0" = "Default";
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "us";
            DefaultIM = "skk";
          };
          "Groups/0/Items/0".Name = "keyboard-us";
          "Groups/0/Items/1".Name = "skk";
        };
      };
    };
  };

  services = {
    xserver.enable = true;
    dbus.enable = true;
    # desktopManager.plasma6.enable = true;
    displayManager.enable = true;
    displayManager.cosmic-greeter.enable = true;
    desktopManager.cosmic.enable = true;
  };

  system.stateVersion = "26.11";
}
