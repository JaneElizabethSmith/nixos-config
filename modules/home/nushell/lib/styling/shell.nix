{ ... }:
{
  programs.nushell.settings = {
    datetime_format = {
      table = null;
      normal = "%Y/%m/%d %H:%M:%S";
    };
    float_precision = 2;
    error_style = "fancy";

    use_ansi_coloring = true;
    highlight_resolved_externals = true;

    footer_mode = 25;
    render_right_prompt_on_last_line = false;
  };
}
