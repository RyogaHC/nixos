{ config, pkgs, ... }:
let
  link = p: config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/nixos/dotfiles/${p}";
in {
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
  ];

  programs = {
    zsh.enable = true;
    zsh.oh-my-zsh.enable = true;
    emacs.enable = true;
  };


  i18n.inputMethod.fcitx5 = {
    systemd.enable = true;
    addons = with pkgs; [ fcitx5-skk ];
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
