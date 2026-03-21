{ lib, ... }:

[
  # ========== [DELETE ONE CHARACTER] ==========
  {
    name = "delete_one_character_backward";
    modifier = "none";
    keycode = "backspace";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: backspace }";
  }
  {
    name = "delete_one_character_forward";
    modifier = "none";
    keycode = "delete";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: delete }";
  }
  # ========== [DELETE WORD] ==========
  {
    name = "delete_one_word_backward";
    modifier = "control";
    keycode = "char_h";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: backspaceword }";
  }
  {
    name = "delete_one_word_forward";
    modifier = "control";
    keycode = "delete";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: deleteword }";
  }
]
