{ inputs, username, ... }:
{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  services.flatpak.enable = true;

  # Packages are declared in other files as following:
  #
  # { inputs, ... }:
  #
  # ...
  #
  # imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];
  services.flatpak.packages = [
    {
      appId = "org.cryptomator.Cryptomator";
      origin = "flathub";
    }
    {
      appId = "org.kde.kontact";
      origin = "flathub";
    }
  ];

  services.flatpak.overrides = {
    "org.cryptomator.Cryptomator".Context = {
      filesystems = [
        "/home/${username}/Drive"
      ];
    };
  };

  services.flatpak.update.onActivation = true;
}
