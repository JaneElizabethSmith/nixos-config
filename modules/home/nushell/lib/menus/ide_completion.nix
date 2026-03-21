{ lib, ... }:
let
  gruv_yellow = "#d8a657";
  gruv_green = "#a9b665";
in
{
  programs.nushell.settings.menus = lib.mkAfter [
    {
      name = "ide_completion_menu";
      only_buffer_difference = false;
      marker = "| ";
      type = {
        layout = "ide";
        min_completion_width = 0;
        max_completion_width = 50;
        max_completion_height = 10;
        padding = 0;
        border = true;
        cursor_offset = 0;
        description_mode = "prefer_right";
        min_description_width = 0;
        max_description_width = 50;
        max_description_height = 10;
        description_offset = 1;
        correct_cursor_pos = false;
      };
      style = {
        text = {
          fg = gruv_green;
        };
        selected_text = {
          attr = "r";
        };
        description_text = {
          fg = gruv_yellow;
        };
        match_text = {
          attr = "u";
        };
        selected_match_text = {
          attr = "ur";
        };
      };
    }
  ];
}
