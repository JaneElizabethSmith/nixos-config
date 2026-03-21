{ pkgs, ... }:
{
  home.packages = with pkgs; [ jjui ];

  programs.jjui.enable = true;

  programs.jjui.settings = {
    limit = 0;

    keys = {
      up = [
        "up"
        "k"
      ];
      down = [
        "down"
        "j"
      ];
      scroll_up = [ "pgup" ];
      scroll_down = [ "pgdown" ];
      jump_to_parent = [ "J" ];
      jump_to_children = [ "K" ];
      jump_to_working_copy = [ "@" ];
      apply = [ "enter" ];
      force_apply = [ "alt+enter" ];
      cancel = [ "esc" ];
      toggle_select = [ " " ];
      new = [ "n" ];
      commit = [ "c" ];
      refresh = [ "ctrl+r" ];
      abandon = [ "a" ];
      diff = [ "d" ];
      quit = [ "q" ];
      help = [ "?" ];
      describe = [ "D" ];
      edit = [ "e" ];
      force_edit = [ "alt+e" ];
      diffedit = [ "E" ];
      absorb = [ "A" ];
      split = [ "s" ];
      split_parallel = [ "alt+s" ];
      undo = [ "u" ];
      redo = [ "U" ];
      revset = [ "L" ];
      exec_jj = [ ":" ];
      exec_shell = [ "$" ];
      ace_jump = [ "f" ];
      quick_search = [ "/" ];
      quick_search_cycle = [ "'" ];
      custom_commands = [ "x" ];
      leader = [ "\\" ];
      suspend = [ "ctrl+z" ];
      set_parents = [ "M" ];

      rebase = {
        mode = [ "r" ];
        revision = [ "r" ];
        source = [ "s" ];
        branch = [ "B" ];
        after = [ "a" ];
        before = [ "b" ];
        onto = [ "o" ];
        insert = [ "i" ];
        skip_emptied = [ "e" ];
      };

      revert = {
        mode = [ "R" ];
        after = [ "a" ];
        before = [ "b" ];
        onto = [ "o" ];
        insert = [ "i" ];
      };

      duplicate = {
        mode = [ "y" ];
        after = [ "a" ];
        before = [ "b" ];
        onto = [ "o" ];
      };

      squash = {
        mode = [ "S" ];
        keep_emptied = [ "e" ];
        use_destination_message = [ "d" ];
        interactive = [ "i" ];
      };

      details = {
        mode = [ "l" ];
        close = [ "h" ];
        split = [ "s" ];
        split_parallel = [ "alt+s" ];
        squash = [ "S" ];
        restore = [ "r" ];
        absorb = [ "A" ];
        diff = [ "d" ];
        select = [
          "m"
          " "
        ];
        revisions_changing_file = [ "*" ];
      };

      evolog = {
        mode = [ "v" ];
        diff = [ "d" ];
        restore = [ "r" ];
      };

      preview = {
        mode = [ "p" ];
        toggle_bottom = [ "P" ];
        scroll_up = [ "ctrl+p" ];
        scroll_down = [ "ctrl+n" ];
        half_page_down = [ "ctrl+d" ];
        half_page_up = [ "ctrl+u" ];
        expand = [ "ctrl+h" ];
        shrink = [ "ctrl+l" ];
      };

      bookmark = {
        mode = [ "b" ];
        set = [ "B" ];
        delete = [ "d" ];
        move = [ "m" ];
        forget = [ "f" ];
        track = [ "t" ];
        untrack = [ "u" ];
      };

      inline_describe = {
        mode = [ "enter" ];
        accept = [
          "alt+enter"
          "ctrl+s"
        ];
        editor = [ "alt+e" ];
      };

      git = {
        mode = [ "g" ];
        push = [ "p" ];
        fetch = [ "f" ];
      };

      oplog = {
        mode = [ "o" ];
        restore = [ "r" ];
        revert = [ "R" ];
      };

      file_search = {
        toggle = [ "ctrl+t" ];
        up = [ "up" ];
        down = [ "down" ];
        accept = [ "enter" ];
        edit = [ "alt+e" ];
      };
    };

    ui = {
      theme = "";
      auto_refresh_interval = 0;
      flash_message_display_seconds = 4;

      tracer = {
        enabled = false;
      };

      colors = {
        "selected" = {
          bg = "#000000";
        };
        "status title" = {
          fg = "#FFFFFF";
          bg = "#D3869B";
          bold = true;
        };
      };

    };

    suggest = {
      exec = {
        mode = "off";
      };
    };

    revisions = {
      log_batching = true;
      log_batch_size = 50;
      # template = "builtin_log_compact";
      # revset = "zzzzzzz";
    };

    preview = {
      revision_command = [
        "show"
        "--color"
        "always"
        "-r"
        "$change_id"
      ];
      evolog_command = [
        "show"
        "--color"
        "always"
        "-r"
        "$commit_id"
      ];
      oplog_command = [
        "op"
        "show"
        "$operation_id"
        "--color"
        "always"
      ];
      file_command = [
        "diff"
        "--color"
        "always"
        "-r"
        "$change_id"
        "$file"
      ];
      position = "auto";
      show_at_start = false;
      width_percentage = 50.0;
      width_increment_percentage = 5.0;
    };

    oplog = {
      limit = 200;
    };

    git = {
      default_remote = "origin";
    };

    ssh = {
      hijack_askpass = false;
    };
  };

}
