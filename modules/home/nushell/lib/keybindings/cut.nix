{ lib, ... }:

[
  {
    name = "cut_selection";
    modifier = "control_alt";
    keycode = "char_x";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: cutselection }";
  }
]
