{ ... }:
{
  programs.nushell.settings.table = {
    mode = "rounded";
    index_mode = "always";
    show_empty = true;
    padding = {
      left = 1;
      right = 1;
    };
    trim = {
      methodology = "wrapping";
      wrapping_try_keep_words = true;
      truncating_suffix = "...";
    };
  };
}
