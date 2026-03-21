{ pkgs, ... }:
{
  imports = [
    ./settings.nix
    ./theme.nix
    ./tmtheme.nix
    ./keymap.nix
  ];

  home.packages = with pkgs; [
    yazi
    # file preview
    poppler
    ffmpeg
    imagemagick
    ueberzugpp
    chafa
    resvg
    p7zip
    jq
    # other
    fd
    ripgrep
    fzf
    zoxide
    wl-clipboard
  ];

  programs.yazi.enable = true;

  programs.yazi.enableNushellIntegration = true;

  programs.yazi.shellWrapperName = "y";
}
