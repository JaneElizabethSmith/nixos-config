{ lib, ... }:

[
  # ========== [COMPLETION MENU] ==========
  {
    name = "next_completion_menu";
    modifier = "none";
    keycode = "tab";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: menu name: completion_menu }
          { send: menunext }
          { edit: complete }
        ]
      }
    '';
  }
  {
    name = "previous_completion_menu";
    modifier = "shift";
    keycode = "backtab";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: menuprevious }";
  }
  {
    name = "ide_completion_menu";
    modifier = "control";
    keycode = "char_n";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: menu name: ide_completion_menu }
          { send: menunext }
          { edit: complete }
        ]
      }
    '';
  }
  # ========== [HISTORY MENU] ==========
  {
    name = "history_menu";
    modifier = "control";
    keycode = "char_r";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: menu name: history_menu }";
  }
  # ========== [HELP MENU] ==========
  {
    name = "help_menu";
    modifier = "none";
    keycode = "f1";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: menu name: help_menu }";
  }
  # ========== [PAGE SCROLL] ==========
  {
    name = "previous_page_menu";
    modifier = "control_alt";
    keycode = "left";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: menupageprevious }";
  }
  {
    name = "next_page_menu";
    modifier = "control_alt";
    keycode = "right";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ send: menupagenext }";
  }
]
