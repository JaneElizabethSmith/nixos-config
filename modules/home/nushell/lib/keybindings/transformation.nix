{ lib, ... }:

[
  {
    name = "swap_graphemes";
    modifier = "control";
    keycode = "char_t";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: swapgraphemes }";
  }
  {
    name = "upper_case_word";
    modifier = "alt";
    keycode = "char_u";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: uppercaseword }";
  }
  {
    name = "lower_case_word";
    modifier = "alt";
    keycode = "char_l";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: lowercaseword }";
  }
  {
    name = "capitalize_char";
    modifier = "alt";
    keycode = "char_c";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: capitalizechar }";
  }
]
