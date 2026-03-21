{ lib, ... }:
let
  gruv_yellow = "#d8a657";
  gruv_green = "#a9b665";
in
{
  programs.nushell.settings.menus = lib.mkAfter [
    {
      name = "completion_menu";
      only_buffer_difference = false;
      marker = "| ";
      type = {
        layout = "columnar";
        columns = 4;
        col_width = 2;
        col_padding = 2;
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
