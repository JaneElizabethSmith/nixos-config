{ lib, ... }:
let
  bg0 = "#1d2021";
  gruv_yellow = "#d8a657";
  gruv_green = "#a9b665";
in
{
  programs.nushell.settings.menus = lib.mkAfter [
    {
      name = "help_menu";
      only_buffer_difference = true;
      marker = "? ";
      type = {
        layout = "description";
        columns = 4;
        col_width = 20;
        col_padding = 2;
        selection_rows = 4;
        description_rows = 10;
      };
      style = {
        text = {
          fg = gruv_green;
        };
        selected_text = {
          fg = bg0;
          bg = gruv_green;
        };
        description_text = {
          fg = gruv_yellow;
        };
      };
    }
  ];
}
