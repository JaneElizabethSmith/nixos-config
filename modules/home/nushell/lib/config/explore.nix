{ lib, ... }:
{
  programs.nushell.settings.explore = {
    status_bar_background = {
      fg = "#1D1F21";
      bg = "#C4C9C6";
    };
    command_bar_text = {
      fg = "#C4C9C6";
    };
    highlight = {
      fg = "black";
      bg = "yellow";
    };
    status = {
      error = {
        fg = "white";
        bg = "red";
      };
      warn = { };
      info = { };
    };
    selected_cell = {
      bg = "light_blue";
    };
  };
}
