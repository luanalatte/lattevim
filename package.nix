{
  # path
  keep-sorted,
  wl-clipboard,
  ripgrep, # required by snacks
  fd, # required by snacks
  git, # snacks git pickers and gitsigns

  #nix
  nixd,
  nixfmt,
  statix,

  # php
  phpantom-lsp,

  # neovim
  vimPlugins,
  wrapNeovim,
}:

wrapNeovim {
  pname = "lattevim";
  userConfig = ./config;

  startPlugins = with vimPlugins; [
    lz-n
    nvim-lspconfig
    (nvim-treesitter.withPlugins (
      p: with p; [
        # keep-sorted start
        bash
        blade
        css
        csv
        diff
        git_rebase
        gitattributes
        gitcommit
        gitignore
        html
        javascript
        jsdoc
        json
        lua
        markdown
        markdown_inline
        nix
        php
        php_only
        phpdoc
        regex
        toml
        xml
        yaml
        # keep-sorted end
      ]
    ))
  ];

  optPlugins = with vimPlugins; [
    # keep-sorted start
    blink-cmp
    bufferline-nvim
    catppuccin-nvim
    conform-nvim
    gitsigns-nvim
    lazydev-nvim
    lualine-nvim
    mini-icons
    mini-pairs
    mini-surround
    nvim-lint
    snacks-nvim
    which-key-nvim
    # keep-sorted end
  ];

  extraPackages = [
    keep-sorted
    wl-clipboard
    ripgrep # required by snacks
    fd # required by snacks
    git # snacks git pickers and gitsigns

    # nix
    nixd
    nixfmt
    statix

    # php
    # phpactor
    phpantom-lsp
    # phpPackages.php-codesniffer
    # phpPackages.php-cs-fixer
    # blade-formatter
  ];
}
