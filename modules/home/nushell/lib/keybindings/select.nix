{ lib, ... }:

[
  {
    name = "select_all";
    modifier = "control_alt";
    keycode = "char_a";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: selectall }";
  }
]
