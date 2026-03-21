{ lib, ... }:

[
  {
    name = "copy_selection";
    modifier = "control_alt";
    keycode = "char_c";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: copyselection }";
  }
]
