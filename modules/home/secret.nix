{ config, ... }:
{
  # Secrets are decrypted in a systemd user service, so services needing secrets must order after it
  systemd.user.services.mbsync.Unit.After = [ "sops-nix.service" ];

  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";

    defaultSopsFile = ../../secrets/secrets.yaml;
    defaultSopsFormat = "yaml";
    defaultSymlinkPath = "/run/user/1000/secrets";
    defaultSecretsMountPoint = "/run/user/1000/secrets.d";
  };
}
