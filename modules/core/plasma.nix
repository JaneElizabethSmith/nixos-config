{ pkgs, ... }:
{
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;

  programs.kdeconnect.enable = true;

  # Remove default Merkuro PIM apps and the Merkuro Contacts tray applet,
  # which caused Akonadi startup delays.
  programs.kde-pim.merkuro = false;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    #kate
  ];

  environment.systemPackages = with pkgs; [
    kdePackages.kdeconnect-kde
    kdePackages.kaddressbook
    kdePackages.kolourpaint
    kdePackages.kcalc
    kdePackages.qtlocation
    #kdePackages.merkuro
  ];

}
