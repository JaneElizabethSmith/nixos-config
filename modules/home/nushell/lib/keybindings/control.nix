{ lib, ... }:

[
  {
    name = "escape";
    modifier = "none";
    keycode = "escape";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: esc }";
  }
  {
    name = "newline_or_run_command";
    modifier = "none";
    keycode = "enter";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: enter }";
  }
  {
    name = "cancel_command";
    modifier = "control";
    keycode = "char_c";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: esc }";
  }
  {
    name = "quit_shell";
    modifier = "control";
    keycode = "char_d";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: ctrld }";
  }
  {
    name = "clear_screen";
    modifier = "control";
    keycode = "char_l";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: clearscreen }";
  }
  {
    name = "search_history";
    modifier = "control";
    keycode = "char_q";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: searchhistory }";
  }
  {
    name = "open_command_editor";
    modifier = "control";
    keycode = "char_o";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: openeditor }";
  }
  {
    name = "redo_change";
    modifier = "control";
    keycode = "char_y";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: redo }";
  }
  {
    name = "undo_change";
    modifier = "control";
    keycode = "char_z";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: undo }";
  }
]
