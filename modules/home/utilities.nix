{ pkgs, ... }:
{
  home.packages = with pkgs; [
    unrar
    libreoffice-qt
  ];
}
