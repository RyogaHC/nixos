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

    configFile = {
      "plasma-localerc" = {
        Formats = {
          LANG = "ja_JP.UTF-8";
        };
        Translations = {
          LANGUAGE = "ja:en_US";
        };
      };
      "kwinrc".Wayland = {
        "InputMethod" = {
          value = "/run/current-system/sw/share/applications/org.fcitx.Fcitx5.desktop";
          shellExpand = true;
        };
      };
    };
  };

  home.packages = with pkgs; [
    gcc
    fzf
    wl-clipboard
    deno
    python3
    tree-sitter
    git
<<<<<<< HEAD
=======
>>>>>>> a2ac29f (a)
    nil
    elan
    zsh-vi-mode
    zsh-syntax-highlighting
    uv
    # kdePackages.karousel
  ];

  services.syncthing.enable = true;
  i18n.inputMethod.fcitx5.systemd.enable = true;

  programs = {
    starship = {
      enable = true;
      enableZshIntegration = true;
    };
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
    zsh = {
      enable = true;
      oh-my-zsh = {
        enable = true;
        plugins = [
          "git"
          "vi-mode"
          "zsh-syntax-highlighting"
        ];
      };
    };
    emacs.enable = true;
    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
      settings = {
        git_protocol = "https";
      };
    };
  };

  home.file = {
    "wallpaper".source = link "wallpaper";
    ".latexmkrc".source = link "latexmkrc";
    "snippets".source = link "snippets";
    ".emacs.d/init.el".source = link "emacs.d/init.el";
    # ".local/share/kwin/scripts/karousel".source = builtins.toPath "${pkgs.kdePackages.karousel}/share/kwin/scripts/karousel";
  };

  xdg.configFile = {
    "nvim".source = link "config/nvim";
    "niri".source = link "config/niri";
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    desktop = "${config.home.homeDirectory}/Desktop";
    documents = "${config.home.homeDirectory}/Documents";
    download = "${config.home.homeDirectory}/Downloads";
    music = "${config.home.homeDirectory}/Music";
    pictures = "${config.home.homeDirectory}/Pictures";
    publicShare = "${config.home.homeDirectory}/Public";
    templates = "${config.home.homeDirectory}/Templates";
    videos = "${config.home.homeDirectory}/Videos";
  };

  home.stateVersion = "26.11";
}
