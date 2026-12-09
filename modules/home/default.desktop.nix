{ ... }:
{
  imports = [
    ./utilities.nix # system tools
    ./browser.nix # browser
    ./torrent.nix # torrenting
    ./media.nix # media players
    ./sonara.nix # music streaming
    ./gaming.nix # gaming-related packages
    ./study.nix # study-related packages
    ./programming.nix # programming-related packages
    ./discord.nix # discord
    ./wechat.nix # wechat
    ./anytype.nix # note taking
    ./ferdium.nix # app service manager
    ./nushell/nushell.nix # shell
    ./helix.nix # editor
    ./zellij/zellij.nix # terminal workspaces
    ./starship.nix # terminal statusline
    ./yazi/yazi.nix # file picker
    ./jujutsu.nix # version control
    ./jjui.nix # version control helper
    ./secret.nix # user secrets
  ];
}
