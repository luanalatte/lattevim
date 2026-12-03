{
  # path
  keep-sorted,
  wl-clipboard,
  ripgrep, # required by snacks
  fd, # required by snacks
  git, # snacks git pickers and gitsigns
  prettierd,
  vscode-langservers-extracted,
  emmet-language-server,
  tailwindcss-language-server,
  typescript-language-server,
  typescript,
  eslint_d,
  nixd,
  nixfmt,
  statix,
  phpantom-lsp,
  taplo,
  yaml-language-server,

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
    SchemaStore-nvim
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
    ts-autotag-nvim
    which-key-nvim
    # keep-sorted end
  ];

  extraPackages = [
    keep-sorted
    wl-clipboard
    ripgrep # required by snacks
    fd # required by snacks
    git # snacks git pickers and gitsigns
    prettierd

    # html / css
    vscode-langservers-extracted
    emmet-language-server
    tailwindcss-language-server

    # js / ts
    typescript-language-server
    typescript
    eslint_d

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

    taplo # toml
    yaml-language-server # yaml
  ];
}
