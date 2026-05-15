{ pkgs, ... }:
let
  kusion = pkgs.callPackage ../../pkgs/kusion/default.nix { };
in
{
  home.packages = with pkgs; [
    # Nix-lang
    nixd
    nixfmt
    nixfmt-tree
    # Rust-lang
    rust-bin.stable.latest.default
    # Go-lang
    go
    # Python-lang
    python315
    uv
    ruff
    ty
    rye
    # Kcl-lang
    kcl
    kcl-language-server
    kusion
    # Tools
    opencode
    dioxus-cli
  ];
}
