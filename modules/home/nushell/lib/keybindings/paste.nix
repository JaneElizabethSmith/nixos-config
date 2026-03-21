{ lib, ... }:

[
  {
    name = "paste_before";
    modifier = "control_alt";
    keycode = "char_v";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: pastecutbufferbefore }";
  }
]
