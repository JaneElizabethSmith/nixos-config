{ pkgs, ... }:
{
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;

  programs.kdeconnect.enable = true;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    #kate
  ];

  environment.systemPackages = with pkgs; [
    kdePackages.kdeconnect-kde
    kdePackages.kolourpaint
    kdePackages.kcalc
    kdePackages.qtlocation
    #kdePackages.merkuro
  ];

}
