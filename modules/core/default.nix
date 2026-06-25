{ ... }:
{
  imports = [
    ./bootloader.nix # bootloader
    ./display.nix # display
    ./keyboard.nix # keyboard
    ./network.nix # network
    ./secret.nix # system-wide secrets
    ./drive.nix # network drive
    ./bluetooth.nix # bluetooth
    ./pipewire.nix # audio
    ./print.nix # printer
    ./program.nix # default system utilities
    ./flatpak.nix # flatpak
    ./wine.nix # wine
    ./steam.nix # steam
    ./system.nix # nix functionality & locale
    ./user.nix # user & home manager
    ./fonts.nix # fonts
    ./plasma.nix # desktop environment
    ./virtualization.nix # virtual machine management
    ./kubernetes.nix # containerization & orchestration
  ];
}
