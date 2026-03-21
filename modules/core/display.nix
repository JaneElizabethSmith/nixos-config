{ pkgs, ... }:
{
  services = {
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
      videoDrivers = [ "amdgpu" ];
      excludePackages = with pkgs; [
        xterm
      ];
    };
  };

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    amdgpu.initrd.enable = true;

    #display.edid.modelines."XMI8193_144" =
    #  "  1086.75   3440 3744 4128 4816   1440 1443 1453 1568   -hsync +vsync";
    #display.outputs."DP-1" = {
    #  edid = "XMI8193_144.bin";
    #  mode = "e";
    #};
  };

  environment.systemPackages = with pkgs; [
    libxcvt
    #read-edid
    #edid-decode
  ];

}
