{ lib, ... }:

[
  # ========== [MOVE WITH ARROW KEYS] ==========
  {
    name = "move_up";
    modifier = "none";
    keycode = "up";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: menuup }
          { send: up }
        ]
      }
    '';
  }
  {
    name = "move_down";
    modifier = "none";
    keycode = "down";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: menudown }
          { send: down }
        ]
      }
    '';
  }
  {
    name = "move_left";
    modifier = "none";
    keycode = "left";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: menuleft }
          { send: left }
        ]
      }
    '';
  }
  {
    name = "move_right_or_take_history_hint";
    modifier = "none";
    keycode = "right";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: historyhintcomplete }
          { send: menuright }
          { send: right }
        ]
      }
    '';
  }
  # ========== [MOVE WORD] ==========
  {
    name = "move_one_word_left";
    modifier = "control";
    keycode = "left";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: movewordleft }";
  }
  {
    name = "move_one_word_right_or_take_history_hint";
    modifier = "control";
    keycode = "right";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: historyhintwordcomplete };
          { send: movewordright }
        ]
      }
    '';
  }
  # ========== [MOVE LINES] ==========
  {
    name = "move_to_line_start";
    modifier = "none";
    keycode = "home";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: movetolinestart }";
  }
  {
    name = "move_to_line_end";
    modifier = "none";
    keycode = "end";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline "{ edit: movetolineend }";
  }
  {
    name = "move_to_line_end_or_take_history_hint";
    modifier = "control";
    keycode = "end";
    mode = "emacs";
    event = lib.hm.nushell.mkNushellInline ''
      {
        until: [
          { send: historyhintcomplete };
          { send: movetolineend }
        ]
      }
    '';
  }
]
