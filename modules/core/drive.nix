{ pkgs, username, ... }:
{
  # Test mount with following
  #
  # 	sudo mount -t davfs https://dav.mailbox.org/servlet/webdav.infostore/Userstore /home/<user>/Drive
  #

  environment.systemPackages = with pkgs; [
    davfs2
  ];

  systemd.tmpfiles.rules = [
    "d /home/${username}/Drive 0755 root root -" # drive folder has to exist before drive can be mounted
  ];

  services.davfs2 = {
    enable = true;
    settings.sections = {
      "/home/${username}/Drive" = {
        # see settings at https://kb.mailbox.org/en/private/drive/the-drive-under-linux-how-to-set-it-up/#modify-the-configuration-file-etcdavfs2davfs2conf
        if_match_bug = true;
        use_locks = false;
        cache_size = 1;
        table_size = 4096;
        delay_upload = true;
        gui_optimize = true;
        buf_size = 64;
      };
    };
  };

  sops.secrets."webdav/mailbox" = {
    mode = "0600";
    path = "/etc/davfs2/secrets";
  };

  systemd.mounts = [
    {
      description = "Webdav mount point";
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      what = "https://dav.mailbox.org/servlet/webdav.infostore/Userstore";
      where = "/home/${username}/Drive";
      options = "x-systemd.automount,uid=1000,gid=1000,file_mode=0664,dir_mode=2775";
      type = "davfs";
    }
  ];

  systemd.automounts = [
    {
      description = "Webdav mount point";
      where = "/home/${username}/Drive";
      wantedBy = [ "multi-user.target" ];
      automountConfig = {
        TimeoutIdleSec = "2m";
      };
    }
  ];

}
