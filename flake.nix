{
  description = "My global tools";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      pkgsUnstable = nixpkgs-unstable.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.buildEnv {
        name = "my-global-tools";
        paths = [
          pkgs.bat
          pkgs.caddy
          pkgs.difftastic
          pkgs.duckdb
          pkgs.fastfetch
          pkgs.fd
          pkgs.ffmpeg-full
          pkgs.fzf
          pkgs.imagemagick
          pkgs.just
          pkgs.just-lsp
          pkgs.lazygit
          pkgs.leiningen
          pkgs.moreutils
          pkgs.nixd
          pkgs.nixfmt
          pkgs.ratarmount
          pkgs.postgrest
          pkgs.ripgrep
          pkgs.scrcpy
          pkgs.shellcheck
          pkgs.shfmt
          pkgs.tree

          pkgsUnstable.pnpm
          pkgsUnstable.yt-dlp
        ];
      };
    };
}
