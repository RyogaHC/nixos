{ config, pkgs, ... }:
let
  link = p: config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/nixos/dotfiles/${p}";
in {
  programs.plasma = {
    enable = true;
    
    workspace = {
      wallpaper = "${config.home.homeDirectory}/wallpaper";
    };

    input.keyboard = {
      options = [
        "ctrl:swapcaps"
      ];
    };

    configFile."plasma-localerc" = {
      Formats = {
        LANG = "ja_JP.UTF-8";
      };
      Translations = {
        LANGUAGE = "ja:en_US";
      };
    };
  };

  home.packages = with pkgs; [
    mpv
    gcc
    fzf
    skkDictionaries.l
    wl-clipboard
    deno
    python3
    tree-sitter
    gh
    nil
    elan
  ];

  services.syncthing.enable = true;

  programs = {
    zsh.enable = true;
    zsh.oh-my-zsh.enable = true;
    emacs.enable = true;
    git = {
      enable = true;
    };
    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
      settings = {
        git_protocol = "https";
      };
    };
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      addons = with pkgs; [
        fcitx5-gtk
        fcitx5-skk
      ];
      settings.inputMethod = {
        GroupOrder."0" = "Default";
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "skk";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "skk";
      };
      waylandFrontend = true;
    };
  };

  home.file = {
    "wallpaper".source = link "wallpaper";
    ".latexmkrc".source = link "latexmkrc";
    "snippets".source = link "snippets";
    ".emacs.d/init.el".source = link "emacs.d/init.el";
  };

  xdg.configFile = {
    "nvim".source = link "config/nvim";
    "niri".source = link "config/niri";
  };

  home.stateVersion = "26.11";
}
