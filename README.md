# My NixOS configuration
I use NixOS and Flakes to manage it.
Please notice that I have not been using NixOS for long time yet, and I am just a student.
Also, this configuration is intended for my personal use.

## Directory structure (2026/12/28)

<details>
<summary>Click to expand full directory tree</summary>

```
.
├── README.md
├── common.nix
├── dotfiles
│   ├── config
│   │   ├── dunst
│   │   │   └── dunstrc
│   │   ├── fuzzel
│   │   │   └── fuzzel.ini
│   │   ├── i3
│   │   │   └── config
│   │   ├── kitty
│   │   │   └── kitty.conf
│   │   ├── niri
│   │   │   └── config.kdl
│   │   ├── nvim
│   │   │   ├── UltiSnips
│   │   │   │   ├── tex.snippets
│   │   │   │   └── typst.snippets
│   │   │   ├── init-old.lua
│   │   │   ├── init.lua
│   │   │   ├── lazy-lock.json
│   │   │   └── lua
│   │   │       ├── config
│   │   │       │   └── lazy.lua
│   │   │       └── plugins
│   │   │           ├── Comment.lua
│   │   │           ├── aerial.lua
│   │   │           ├── auto-save.lua
│   │   │           ├── bufferline.lua
│   │   │           ├── cmp-buffer.lua
│   │   │           ├── cmp-cmdline.lua
│   │   │           ├── cmp-nvim-lsp.lua
│   │   │           ├── cmp-nvim-ultisnips.lua
│   │   │           ├── cmp-path.lua
│   │   │           ├── cmp-skkeleton.lua
│   │   │           ├── cord.lua
│   │   │           ├── denops.lua
│   │   │           ├── hichunk.lua
│   │   │           ├── leap.lua
│   │   │           ├── llm.lua
│   │   │           ├── lualine.lua
│   │   │           ├── neopywal.lua
│   │   │           ├── nvim-autopairs.lua
│   │   │           ├── nvim-cmp.lua
│   │   │           ├── nvim-colorizer.lua
│   │   │           ├── nvim-lspconfig.lua
│   │   │           ├── nvim-paredit.lua
│   │   │           ├── nvim-scrollbar.lua
│   │   │           ├── nvim-surround.lua
│   │   │           ├── nvim-treesitter-context.lua
│   │   │           ├── nvim-treesitter.lua
│   │   │           ├── oil.lua
│   │   │           ├── orgmode.lua
│   │   │           ├── plenary.lua
│   │   │           ├── private_lean.lua
│   │   │           ├── rainbow-delimiters.lua
│   │   │           ├── screenkey.lua
│   │   │           ├── skkeleton.lua
│   │   │           ├── telescope-file-browser.lua
│   │   │           ├── telescope.lua
│   │   │           ├── toggleterm.lua
│   │   │           ├── tokyonight.lua
│   │   │           ├── typst-preview.lua
│   │   │           ├── typst.lua
│   │   │           ├── ultisnips.lua
│   │   │           ├── vim-repeat.lua
│   │   │           ├── vim-snippets.lua
│   │   │           ├── vim-table-mode.lua
│   │   │           ├── vim-tex.lua
│   │   │           ├── vlime.lua
│   │   │           └── which-key.lua
│   │   ├── polybar
│   │   │   └── config.ini
│   │   ├── sway
│   │   │   └── config
│   │   └── waybar
│   │       ├── config.jsonc
│   │       └── style.css
│   ├── emacs.d
│   │   └── init.el
│   ├── latexmkrc
│   ├── snippets
│   │   └── tex.lua
│   └── wallpaper
├── flake.lock
├── flake.nix
├── home.nix
└── hosts
    ├── nixos
    │   ├── default.nix
    │   └── hardware-configuration.nix
    └── nixos-laptop
        ├── default.nix
        └── hardware-configuration.nix

21 directories, 74 files
```
</details>

## Installation
`<hostname>` below is to be replaced with your actual hostname.

+ Install NixOS from the official `.iso` file.

+ Install `git` and `vim` via nix-shell:
```bash
nix-shell -p git vim
```

+ Clone this repository:
```bash
cd ~
git clone https://github.com/RyogaHC/nixos.git
cd nixos
```

+ Copy `hardware-configuration.nix` to `~/nixos/hosts/<hostname>/hardware-configuration.nix`:
```bash
cp /etc/nixos/hardware-configuration.nix hosts/<hostname>
git add hosts/<hostname>/hardware-configuration.nix
```

+ Apply the settings and reboot:
```bash
sudo nixos-rebuild switch --flake .#<hostname>
reboot
```

+ Change the path of flake dir:
```bash
sudo rm -rf /etc/nixos
sudo ln -s ~/nixos /etc/nixos
```


