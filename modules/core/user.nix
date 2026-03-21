{
  pkgs,
  pkgs-stable,
  inputs,
  username,
  host,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    extraSpecialArgs = {
      inherit
        inputs
        username
        pkgs-stable
        host
        ;
    };
    sharedModules = [ inputs.sops-nix.homeManagerModules.sops ];
    users.${username} = {
      imports = if (host == "desktop") then [ ./../home/default.desktop.nix ] else [ ./../home ];
      home.username = "${username}";
      home.homeDirectory = "/home/${username}";
      home.stateVersion = "25.11";
      programs.home-manager.enable = true;
    };
    backupFileExtension = "hm-backup";
  };

  users.users.${username} = {
    isNormalUser = true;
    description = "${username}";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.nushell;
  };
  nix.settings.allowed-users = [ "${username}" ];
}
