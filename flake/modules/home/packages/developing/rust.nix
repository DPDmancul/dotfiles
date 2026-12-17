{ config, pkgs, lib, ... }:
{
  imports = [
    ../../nvim/lsp.nix
  ];

  home.packages = with pkgs; [
    cargo rustc clippy rustfmt
  ];
  nvimLSP.rust_analyzer = pkgs.rust-analyzer;
}
