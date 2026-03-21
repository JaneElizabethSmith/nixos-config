{ lib, ... }:
{
  programs.nushell.settings.plugin_gc = {
    default = {
      enabled = true;
      stop_after = lib.hm.nushell.mkNushellInline "10sec";
    };
    plugins = { };
  };
}
