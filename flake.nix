{
  description = "Custom neovim setup";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.xz";
    # nixpkgs-master.url = "github:NixOS/nixpkgs/master";

    gift-wrap = {
      url = "github:tgirlcloud/gift-wrap";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      gift-wrap,
      # nixpkgs-master,
      ...
    }:
    let
      inherit (nixpkgs) lib;

      forAllSystems =
        f: lib.genAttrs lib.systems.flakeExposed (system: f system nixpkgs.legacyPackages.${system});

    in
    {
      packages = forAllSystems (
        system: pkgs:
        let
          # pkgs-master = nixpkgs-master.legacyPackages.${system};
          gift-wrap' = gift-wrap.packages.${system};

          scope = pkgs.lib.makeScope pkgs.newScope (self: {
            lattevim = self.callPackage ./package.nix { };

            # inherit (pkgs-master) phpantom-lsp;
            inherit (gift-wrap') wrapNeovim;
          });
        in
        {
          inherit (scope) lattevim;
          default = scope.lattevim;
        }
      );

      devShells = forAllSystems (
        system: pkgs: {
          default = pkgs.mkShellNoCC {
            packages = with pkgs; [
              lua-language-server
              stylua
            ];
          };
        }
      );
    };
}
